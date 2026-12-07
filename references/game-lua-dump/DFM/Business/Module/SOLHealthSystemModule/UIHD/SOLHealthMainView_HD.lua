-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD
-- Debug sources: @SOLHealthMainView_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthMainView_HD = {}

-- Original source @SOLHealthMainView_HD.lua, lines 40-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:Ctor]
SOLHealthMainView_HD.Ctor = function(self)
  self._wtBodyMain = SOLHealthBodyWidget:NewIns(self)
  self._wtBuffItemClass = self.BPBuffItemClass
  self._healthPartWidgetMap = {}
  self._healthPartWidgetMap[ECharacterPart.Head] = SOLHealthPartBtn3_HD:NewIns(self.Healthy_Head, nil, ECharacterPart.Head, self._wtBuffItemClass)
  self._healthPartWidgetMap[ECharacterPart.Thorax] = SOLHealthPartBtn3_HD:NewIns(self.Healthy_Thorax, nil, ECharacterPart.Thorax, self._wtBuffItemClass)
  self._healthPartWidgetMap[ECharacterPart.Abdomen] = SOLHealthPartBtn3_HD:NewIns(self.Healthy_Abdomen, nil, ECharacterPart.Abdomen, self._wtBuffItemClass)
  self._healthPartWidgetMap[ECharacterPart.RightArm] = SOLHealthPartBtn3_HD:NewIns(self.Healthy_RightArm, nil, ECharacterPart.RightArm, self._wtBuffItemClass)
  self._healthPartWidgetMap[ECharacterPart.LeftArm] = SOLHealthPartBtn3_HD:NewIns(self.Healthy_LeftArm, nil, ECharacterPart.LeftArm, self._wtBuffItemClass)
  self._healthPartWidgetMap[ECharacterPart.RightLeg] = SOLHealthPartBtn3_HD:NewIns(self.Healthy_RightLeg, nil, ECharacterPart.RightLeg, self._wtBuffItemClass)
  self._healthPartWidgetMap[ECharacterPart.LeftLeg] = SOLHealthPartBtn3_HD:NewIns(self.Healthy_LeftLeg, nil, ECharacterPart.LeftLeg, self._wtBuffItemClass)
  self._healthEffectWidgetMap = {}
  self._healthEffectWidgetMap[ECharacterPart.Head] = self.WBP_Healthy_Recover_Head
  self._healthEffectWidgetMap[ECharacterPart.Thorax] = self.WBP_Healthy_Recover_Throx
  self._healthEffectWidgetMap[ECharacterPart.Abdomen] = self.WBP_Healthy_Recover_Abdomen
  self._healthEffectWidgetMap[ECharacterPart.RightArm] = self.WBP_Healthy_Recover_RightArm
  self._healthEffectWidgetMap[ECharacterPart.LeftArm] = self.WBP_Healthy_Recover_LeftArm
  self._healthEffectWidgetMap[ECharacterPart.RightLeg] = self.WBP_Healthy_Recover_RightLeg
  self._healthEffectWidgetMap[ECharacterPart.LeftLeg] = self.WBP_Healthy_Recover_LeftLeg
  self._healthEffectWidgetMap[10] = self.WBP_Healthy_Recover_Health
  self._healthEffectWidgetMap[11] = self.WBP_Healthy_Recover_Armor
  self.curSelectPartWidget = nil
  self._wtRoot = self.Root
  self._wtDrugItemView1 = self:Wnd("DrugsSlotView1", SOLHealthItemView_HD)
  self._wtDrugItemView2 = self:Wnd("DrugsSlotView2", SOLHealthItemView_HD)
  self._wtDrugItemView3 = self:Wnd("DrugsSlotView3", SOLHealthItemView_HD)
  self._wtDrugItemView4 = self:Wnd("DrugsSlotView4", SOLHealthItemView_HD)
  self._startDrugPosition = self._wtDrugItemView1.Slot:GetPosition().X
  self._wtDrugItemListView = self:Wnd("WBP_Healthy_DrugsSlotViewTips_Pc", SOLHealthItemViewList_HD)
  self._bIsOpenHealthListView = false
end

-- Original source @SOLHealthMainView_HD.lua, lines 94-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnLootingItemMove]
SOLHealthMainView_HD.OnLootingItemMove = function(self, itemMoveInfo)
  loginfo("SOLHealthMainView_HD OnLootingItemMove ", itemMoveInfo.item.id, " ", itemMoveInfo.Reason)
  local item = itemMoveInfo.item
  local itemHealthRow = ItemConfigTool.GetHealthInfoById(item.id)
  if itemHealthRow then
    if itemMoveInfo.Reason == PropChangeType.Add or itemMoveInfo.Reason == PropChangeType.Del or itemMoveInfo.Reason == PropChangeType.Move then
      local ItemView = self:GetDrugItemViewBySubType(itemHealthRow.SubType)
      if ItemView then
        Module.SOLHealthSystem.Field._bMedItemsDirty = true
        self:InitHealthItems()
      end
      if self._wtDrugItemListView:IsVisible() then
        self:RefreshHealthListView(Module.SOLHealthSystem.Field.hoverItemType)
      end
    else
      local ItemView = self:GetDrugItemViewBySubType(itemHealthRow.SubType)
      if ItemView and ItemView.item and ItemView.item.gid == item.gid then
        ItemView:RefreshItem()
      end
      if self._wtDrugItemListView:IsVisible() then
        self._wtDrugItemListView:Refresh()
      end
    end
  else
    return
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 125-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:GetDrugItemViewBySubType]
SOLHealthMainView_HD.GetDrugItemViewBySubType = function(self, subType)
  if subType == EItemHealthSubType.HP then
    return self._wtDrugItemView1
  elseif subType == EItemHealthSubType.Painkiller then
    return self._wtDrugItemView2
  elseif subType == EItemHealthSubType.OperationKits then
    return self._wtDrugItemView3
  elseif subType == EItemHealthSubType.BodyArmor or subType == EItemHealthSubType.HelmetArmor then
    return self._wtDrugItemView4
  end
  return nil
end

-- Original source @SOLHealthMainView_HD.lua, lines 138-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:InitHealthItems]
SOLHealthMainView_HD.InitHealthItems = function(self)
  SOLHealthSystemLogic.InitMedItemsMap()
  local MedItemsMap = Module.SOLHealthSystem.Field.MedItemsMap
  self:InitSignleHealthItem(EItemHealthSubType.HP)
  self:InitSignleHealthItem(EItemHealthSubType.Painkiller)
  self:InitSignleHealthItem(EItemHealthSubType.OperationKits)
  if MedItemsMap[EItemHealthSubType.BodyArmor] and #MedItemsMap[EItemHealthSubType.BodyArmor] > 0 then
    self:InitSignleHealthItem(EItemHealthSubType.BodyArmor)
  elseif MedItemsMap[EItemHealthSubType.HelmetArmor] and 0 < #MedItemsMap[EItemHealthSubType.HelmetArmor] then
    self:InitSignleHealthItem(EItemHealthSubType.HelmetArmor)
  else
    self._wtDrugItemView4:InitEmpty()
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 164-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:InitSignleHealthItem]
SOLHealthMainView_HD.InitSignleHealthItem = function(self, subType)
  local DrugItemView = self:GetDrugItemViewBySubType(subType)
  if not DrugItemView then
    return
  end
  local MedItemsMap = Module.SOLHealthSystem.Field.MedItemsMap
  local TotalCnt = 0
  if subType == EItemHealthSubType.HelmetArmor or subType == EItemHealthSubType.BodyArmor then
    if MedItemsMap[EItemHealthSubType.HelmetArmor] ~= nil and 0 < #MedItemsMap[EItemHealthSubType.HelmetArmor] then
      TotalCnt = TotalCnt + #MedItemsMap[EItemHealthSubType.HelmetArmor]
    end
    if MedItemsMap[EItemHealthSubType.BodyArmor] ~= nil and 0 < #MedItemsMap[EItemHealthSubType.BodyArmor] then
      TotalCnt = TotalCnt + #MedItemsMap[EItemHealthSubType.BodyArmor]
    end
  elseif MedItemsMap[subType] ~= nil then
    TotalCnt = #MedItemsMap[subType]
  end
  if 0 < TotalCnt then
    local bShowCheckBox = false
    if 1 < TotalCnt then
      bShowCheckBox = true
    end
    DrugItemView:InitItem(MedItemsMap[subType][1], subType, bShowCheckBox)
  else
    DrugItemView:InitEmpty()
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 197-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnOpen]
SOLHealthMainView_HD.OnOpen = function(self)
  loginfo("SOLHealthMainView_HD OnOpen ")
  self:OnCustomShow()
end

-- Original source @SOLHealthMainView_HD.lua, lines 203-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnClose]
SOLHealthMainView_HD.OnClose = function(self)
  self:OnCustomHide()
  loginfo("SOLHealthMainView_HD OnClose ")
end

-- Original source @SOLHealthMainView_HD.lua, lines 210-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnCustomShow]
SOLHealthMainView_HD.OnCustomShow = function(self)
  Module.SOLHealthSystem.Field.wtSOLHealthMainView = self
  loginfo("SOLHealthMainView_HD OnCustomShow ")
  local character = UGameplayBlueprintHelper.GetLocalFocusCharacterBase(GetWorld())
  if not character then
    loginfo("SOLHealthMainView_HD OnCustomShow no character return")
    return
  end
  if character ~= self._cacheChar then
    self:RemoveDelegate(self._cacheChar, self._cacheHealthCom)
  end
  self._cacheChar = character
  self._cacheHealthCom = self._cacheChar:GetComponentByClass(USOLHealthDataComponent)
  self._cacheEquipCom = self._cacheChar:GetComponentByClass(USOLCharacterEquipComponent)
  Module.SOLHealthSystem.Field.healthComponent = self._cacheHealthCom
  Module.SOLHealthSystem.Field.equipCom = self._cacheEquipCom
  Module.SOLHealthSystem.Field.useItemMgr = UInventoryUseItemManager.Get(character)
  if isvalid(Module.SOLHealthSystem.Field.equipCom) then
    local equipCom = Module.SOLHealthSystem.Field.equipCom
    local BreastPlate = equipCom:GetArmorInfoByType(EEquipmentType.BreastPlate)
    local HelmetInfo = equipCom:GetArmorInfoByType(EEquipmentType.Helmet)
    Module.SOLHealthSystem.Field.cahceBreastPlate = BreastPlate
    Module.SOLHealthSystem.Field.cahceHelmetInfo = HelmetInfo
  end
  if not isvalid(self._cacheHealthCom) then
    return
  end
  Timer.DelayCall(0.1, function()
    self._wtBodyMain:InitData(self._cacheHealthCom)
  end)
  Module.SOLHealthSystem.Field.character = character
  self:RegisterDelegate(self._cacheChar, self._cacheHealthCom)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self.OnLootingItemMove, self)
  self:RefreshHealthBtn()
  self:RefreshHealthBtnArmorInfo()
  LuaTickController:Get():RegisterTick(self)
  self._buffDity = true
  if isvalid(Module.SOLHealthSystem.Field.useItemMgr) then
    local preUseItemInfo = Module.SOLHealthSystem.Field.useItemMgr.PreUseItemInfo
    self:_OnRepUseItemInfo(preUseItemInfo, character)
  end
  self:PlayAnimationForward(self.Anima_in, 1.0, false)
  self:InitHealthItems()
  self._wtDrugItemListView:Hide()
  self._bIsOpenHealthListView = false
end

-- Original source @SOLHealthMainView_HD.lua, lines 269-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnCustomHide]
SOLHealthMainView_HD.OnCustomHide = function(self)
  loginfo("SOLHealthMainView_HD OnCustomHide ")
  Module.SOLHealthSystem.Field.wtSOLHealthMainView = nil
  self:RemoveDelegate(self._cacheChar, self._cacheHealthCom)
  if self._curSubView then
    self._curSubView:Hide()
  end
  LuaTickController:Get():RemoveTick(self)
  SOLHealthSystemLogic.ClosePartItemDetailView()
  Module.SOLHealthSystem.Field:ClearState()
  self.curSelectPartWidget = nil
  self:UpdateHealthBtnSeleteState()
  if IsHD() then
    self:EnableNavigationGroup(false)
    self._bIsOpenHealthListView = false
  end
  self:RemoveAllLuaEvent()
end

-- Original source @SOLHealthMainView_HD.lua, lines 298-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:Update]
SOLHealthMainView_HD.Update = function(self, t)
  for key, value in pairs(self._healthPartWidgetMap) do
    value:Update(t)
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 311-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:RegisterDelegate]
SOLHealthMainView_HD.RegisterDelegate = function(self, character, healthCom)
  if self.bRegDelate then
    return
  end
  self.bRegDelate = true
  if isvalid(healthCom) and ULAI.IsSubClassOf(healthCom, USOLHealthDataComponent) then
    self._onHealthChangeDeleagteHandle = healthCom.OnHealthChanged:Add(CreateCPlusCallBack(self.OnCharaterHealthChange, self))
    self._OnHealthStateChangeHandle = healthCom.OnSolHealthStateChanged:Add(CreateCPlusCallBack(self.OnHealthStateChange, self))
    self._OnSolHealthChangedHandle = healthCom.OnSolHealthChanged:Add(CreateCPlusCallBack(self._OnSolHealthChanged, self))
  end
  if isvalid(character) then
    local equipComponent = character:GetComponentByClass(UCharacterEquipComponent)
    if equipComponent then
      self._OnArmorInfoChangedHandle = equipComponent.OnClientEquipChanged:Add(CreateCPlusCallBack(self._OnArmorInfoChanged, self))
    end
    self._OnClientNotifyAddBuffHandle = character.OnClientNotifyAddBuff:Add(CreateCPlusCallBack(self.OnCharacterBuffAdd, self))
    self._OnClientNotifyRemoveBuffHandle = character.OnClientNotifyRemoveBuff:Add(CreateCPlusCallBack(self.OnCharacterBuffRemove, self))
  end
  self._onRepUseItemInfoHandle = UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnRepUseItemInfo:Add(self._OnRepUseItemInfo, self)
end

-- Original source @SOLHealthMainView_HD.lua, lines 336-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:RemoveDelegate]
SOLHealthMainView_HD.RemoveDelegate = function(self, character, healthCom)
  if not self.bRegDelate then
    return
  end
  self.bRegDelate = false
  if isvalid(healthCom) and isvalid(healthCom) and ULAI.IsSubClassOf(healthCom, USOLHealthDataComponent) then
    healthCom.OnHealthChanged:Remove(self._onHealthChangeDeleagteHandle)
    healthCom.OnSolHealthStateChanged:Remove(self._OnHealthStateChangeHandle)
    healthCom.OnSolHealthChanged:Remove(self._OnSolHealthChangedHandle)
  end
  if isvalid(character) then
    local equipComponent = character:GetComponentByClass(UCharacterEquipComponent)
    if equipComponent and self._OnArmorInfoChangedHandle then
      equipComponent.OnClientEquipChanged:Remove(self._OnArmorInfoChangedHandle)
      self._OnArmorInfoChangedHandle = nil
    end
    character.OnClientNotifyAddBuff:Remove(self._OnClientNotifyAddBuffHandle)
    character.OnClientNotifyRemoveBuff:Remove(self._OnClientNotifyRemoveBuffHandle)
  end
  if self._onRepUseItemInfoHandle then
    UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnRepUseItemInfo:Remove(self._onRepUseItemInfoHandle)
    self._onRepUseItemInfoHandle = nil
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 369-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:RefreshHealthBtn]
SOLHealthMainView_HD.RefreshHealthBtn = function(self, bInit)
  if not isvalid(self._cacheHealthCom) then
    return
  end
  for key, healthPartWidge in pairs(self._healthPartWidgetMap) do
    local healthPart = healthPartWidge.healthPart
    local healthState = self._cacheHealthCom:GetPartHealthState(healthPart)
    local listenBuffId = self._cacheHealthCom:GetHealthHitTrigger(healthPart).BrokenBuffId
    healthPartWidge:BindData(listenBuffId)
    healthPartWidge:SetHealthState(healthState)
  end
  self:UpdateHealthBtnSeleteState()
end

-- Original source @SOLHealthMainView_HD.lua, lines 383-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:RefreshHealthBtnArmorInfo]
SOLHealthMainView_HD.RefreshHealthBtnArmorInfo = function(self)
  local BreastPlate = Module.SOLHealthSystem.Field.cahceBreastPlate
  local HelmetInfo = Module.SOLHealthSystem.Field.cahceHelmetInfo
  local ProtectPart = {}
  if BreastPlate.ItemId > 0 then
    local protectName = string.lower(BreastPlate.ProtecetName)
    if protectName == "light" then
      table.insert(ProtectPart, ECharacterPart.Thorax)
    elseif protectName == "mid" then
      table.insert(ProtectPart, ECharacterPart.Thorax)
      table.insert(ProtectPart, ECharacterPart.Abdomen)
    elseif protectName == "heavy" then
      table.insert(ProtectPart, ECharacterPart.Thorax)
      table.insert(ProtectPart, ECharacterPart.Abdomen)
      table.insert(ProtectPart, ECharacterPart.LeftArm)
      table.insert(ProtectPart, ECharacterPart.RightArm)
    end
  end
  if HelmetInfo.ItemId > 0 then
    table.insert(ProtectPart, ECharacterPart.Head)
  end
  for key, healthPartWidge in pairs(self._healthPartWidgetMap) do
    local healthPart = healthPartWidge.healthPart
    if table.contains(ProtectPart, healthPart) then
      healthPartWidge:SetProtected(true)
    else
      healthPartWidge:SetProtected(false)
    end
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 417-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnCharacterBuffAdd]
SOLHealthMainView_HD.OnCharacterBuffAdd = function(self, clientBuff)
  local buffId = clientBuff.BuffID
  local characterPart = clientBuff.CharacterPart
  for key, value in pairs(self._healthPartWidgetMap) do
    value:OnCharacterBuffAdd(buffId, clientBuff)
  end
  self:MarkBuffDirty()
end

-- Original source @SOLHealthMainView_HD.lua, lines 432-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnCharacterBuffRemove]
SOLHealthMainView_HD.OnCharacterBuffRemove = function(self, buffId, bPause, characterPart)
  for key, value in pairs(self._healthPartWidgetMap) do
    value:OnCharacterBuffRemove(buffId, bPause, characterPart)
  end
  self:MarkBuffDirty()
end

-- Original source @SOLHealthMainView_HD.lua, lines 441-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:MarkBuffDirty]
SOLHealthMainView_HD.MarkBuffDirty = function(self)
  self._buffDity = true
end

-- Original source @SOLHealthMainView_HD.lua, lines 446-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:_OnArmorInfoChanged]
SOLHealthMainView_HD.OnArmorInfoChanged = function(self)
  if isvalid(Module.SOLHealthSystem.Field.equipCom) then
    local equipCom = Module.SOLHealthSystem.Field.equipCom
    local BreastPlate = equipCom:GetArmorInfoByType(EEquipmentType.BreastPlate)
    local HelmetInfo = equipCom:GetArmorInfoByType(EEquipmentType.Helmet)
    Module.SOLHealthSystem.Field.cahceBreastPlate = BreastPlate
    Module.SOLHealthSystem.Field.cahceHelmetInfo = HelmetInfo
  end
  self:UpdateArmor()
end

-- Original source @SOLHealthMainView_HD.lua, lines 457-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnCharaterHealthChange]
SOLHealthMainView_HD.OnCharaterHealthChange = function(self, healthChange)
  self:UpdateHealth()
end

-- Original source @SOLHealthMainView_HD.lua, lines 464-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:UpdateArmor]
SOLHealthMainView_HD.UpdateArmor = function(self)
  self._wtBodyMain:UpdateArmorImgs()
  self:RefreshHealthBtnArmorInfo()
end

-- Original source @SOLHealthMainView_HD.lua, lines 470-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:UpdateDrugItemList]
SOLHealthMainView_HD.UpdateDrugItemList = function(self)
end

-- Original source @SOLHealthMainView_HD.lua, lines 474-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:UpdateHealthBtnSeleteState]
SOLHealthMainView_HD.UpdateHealthBtnSeleteState = function(self)
  for key, healthPartWidge in pairs(self._healthPartWidgetMap) do
    if healthPartWidge.healthPart == Module.SOLHealthSystem.Field.curWantUsePart then
      healthPartWidge:SetSelect(true)
    else
      healthPartWidge:SetSelect(false)
    end
  end
  self._wtBodyMain:UpdateLines()
end

-- Original source @SOLHealthMainView_HD.lua, lines 488-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnHealthStateChange]
SOLHealthMainView_HD.OnHealthStateChange = function(self, target, characterPart, oldState, newState)
  if self._healthPartWidgetMap[characterPart] == nil then
    return
  end
  if oldState ~= newState then
    if newState == ECharacterPartHealthState.Fine then
      self._wtBodyMain:ProcessEffect_PartHealth_Heal(characterPart)
      self:ProcessEffect_PartHealth_Heal(characterPart)
      local animTime = 1.5
      self._healthPartWidgetMap[characterPart]:SetHealthState(ECharacterPartHealthState.Fine)
      Timer.DelayCall(animTime, function()
        self._wtBodyMain:OnHealthStateChange(characterPart, oldState, newState)
      end)
    else
      self._healthPartWidgetMap[characterPart]:SetHealthState(newState)
      self._wtBodyMain:OnHealthStateChange(characterPart, oldState, newState)
    end
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 512-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:_OnClickClose]
SOLHealthMainView_HD.OnClickClose = function(self)
  Module.SOLHealthSystem:CloseMainView()
end

-- Original source @SOLHealthMainView_HD.lua, lines 522-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnStartUsingItem]
SOLHealthMainView_HD.OnStartUsingItem = function(self, item)
end

-- Original source @SOLHealthMainView_HD.lua, lines 530-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:_OnRepUseItemInfo]
SOLHealthMainView_HD.OnRepUseItemInfo = function(self, preUseItemInfo, character)
  if character ~= self._cacheChar then
    return
  end
  local gid = preUseItemInfo.PreUseItemGID
  local wantUsePart = preUseItemInfo.WantUsePart
  local useItemState = preUseItemInfo.UseItemState
  local itemId = preUseItemInfo.PreUseItemId
  local itemHealthTable = Facade.TableManager:GetTable("ItemHealth")
  if gid == 0 then
    itemId = self._lastUseItemId
  else
    self._lastUseItemId = itemId
  end
  local itemHealthRow = itemHealthTable[tostring(itemId)]
  if itemHealthRow == nil then
    return
  end
  for _, functionTag in pairs(itemHealthRow.FunctionTags) do
    if functionTag == EUseItemFunctionType.PartHealth then
      self:ProcessEffect_PartHealth(gid, wantUsePart, useItemState)
    elseif functionTag == EUseItemFunctionType.HP then
      self:ProcessEffect_HP(gid, useItemState)
    elseif functionTag == EUseItemFunctionType.Armor then
      self:ProcessEffect_Armor(gid, useItemState)
    end
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 562-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:ProcessEffect_PartHealth]
SOLHealthMainView_HD.ProcessEffect_PartHealth = function(self, gid, wantUsePart, useItemState)
  if gid == 0 or self._LastHealingPart ~= wantUsePart then
    if self._LastHealingPart then
      self._healthEffectWidgetMap[self._LastHealingPart]:SetVisibility(ESlateVisibility.Collapsed)
    end
    self._LastHealingPart = nil
  end
  if gid ~= 0 and useItemState == ERepUseItemState.Using then
    local Widget = self._healthEffectWidgetMap[wantUsePart]
    if Widget ~= nil then
      Widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      Widget:PlayAnimation(Widget.Anima_heal, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
      self._LastHealingPart = wantUsePart
    end
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 580-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:ProcessEffect_PartHealth_Heal]
SOLHealthMainView_HD.ProcessEffect_PartHealth_Heal = function(self, part)
  local Widget = self._healthEffectWidgetMap[part]
  if Widget then
    Widget:StopAnimation(Widget.Anima_heal)
  end
  if part == ECharacterPart.RightArm then
    self:PlayAnimation(self.Anima_RightArm, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  elseif part == ECharacterPart.LeftArm then
    self:PlayAnimation(self.Anima_LeftArm, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  elseif part == ECharacterPart.RightLeg then
    self:PlayAnimation(self.Anima_RightLeg, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  elseif part == ECharacterPart.LeftLeg then
    self:PlayAnimation(self.Anima_LeftLeg, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  elseif part == ECharacterPart.Head then
    self:PlayAnimation(self.Anima_head, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  elseif part == ECharacterPart.Thorax then
    self:PlayAnimation(self.Anima_Thorax, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  elseif part == ECharacterPart.Abdomen then
    self:PlayAnimation(self.Anima_Abdomen, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 604-606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:ProcessEffect_HP]
SOLHealthMainView_HD.ProcessEffect_HP = function(self, gid, useItemState)
end

-- Original source @SOLHealthMainView_HD.lua, lines 613-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:PrepareLineInfos]
SOLHealthMainView_HD.PrepareLineInfos = function(self)
  local function tmpAddLine(Part, PointWidget, PartWidget)
    local rootGeo = self.Root:GetCachedGeometry()
    
    local StartGeo = PointWidget:GetCachedGeometry()
    local EndGeo = PartWidget:GetCachedGeometry()
    local StartAbsPos = StartGeo:GetAbsolutePosition()
    local EndAbsPos = EndGeo:GetAbsolutePosition()
    StartAbsPos = rootGeo:AbsoluteToLocal(StartAbsPos) + FVector2D(50, 50)
    EndAbsPos = rootGeo:AbsoluteToLocal(EndAbsPos) + FVector2D(560, 55)
    self:AddLine(Part, StartAbsPos, EndAbsPos)
  end

  tmpAddLine(ECharacterPart.Head, self.Injured_Head, self.WBP_Healthy_Head)
  tmpAddLine(ECharacterPart.Thorax, self.Injured_Thorax, self.WBP_Healthy_Thorax)
  tmpAddLine(ECharacterPart.Abdomen, self.Injured_Abdomen, self.WBP_Healthy_Abdomen)
  tmpAddLine(ECharacterPart.LeftArm, self.Injured_LeftArm, self.WBP_Healthy_LeftArm)
  tmpAddLine(ECharacterPart.RightArm, self.Injured_RightArm, self.WBP_Healthy_RightArm)
  tmpAddLine(ECharacterPart.LeftLeg, self.Injured_LeftLeg, self.WBP_Healthy_LeftLeg)
  tmpAddLine(ECharacterPart.RightLeg, self.Injured_RightLeg, self.WBP_Healthy_RightLeg)
end

-- Original source @SOLHealthMainView_HD.lua, lines 637-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OpenHealthItemListView]
SOLHealthMainView_HD.OpenHealthItemListView = function(self, subType, hoverView)
  self:StopAnimation(self.Tips_out)
  self._wtDrugItemListView:Show()
  self:PlayAnimation(self.Tips_In, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  local startPos = self._startDrugPosition
  local idx = 0
  if subType == EItemHealthSubType.HP then
    idx = 0
  elseif subType == EItemHealthSubType.Painkiller then
    idx = 1
  elseif subType == EItemHealthSubType.OperationKits then
    idx = 2
  elseif subType == EItemHealthSubType.BodyArmor or subType == EItemHealthSubType.HelmetArmor then
    idx = 3
  end
  local widgetSlot = self._wtDrugItemListView.Slot
  local newPos = startPos + idx * 147
  local currentPos = widgetSlot:GetPosition()
  currentPos = FVector2D(newPos, currentPos.Y)
  widgetSlot:SetPosition(currentPos)
  Module.SOLHealthSystem.Field.hoverItemType = subType
  self:RefreshHealthListView(Module.SOLHealthSystem.Field.hoverItemType)
  if IsHD() then
    self:EnableNavigationGroup(true)
    self._bIsOpenHealthListView = true
  end
  Module.SOLHealthSystem.Config.evtOnHDSOLHealthItemListViewOpen:Invoke(subType)
end

-- Original source @SOLHealthMainView_HD.lua, lines 673-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:RefreshHealthListView]
SOLHealthMainView_HD.RefreshHealthListView = function(self, subType)
  local MedItemsMap = Module.SOLHealthSystem.Field.MedItemsMap
  local Items = {}
  if subType == EItemHealthSubType.HelmetArmor or subType == EItemHealthSubType.BodyArmor then
    if subType == EItemHealthSubType.BodyArmor then
      for index, value in ipairs(MedItemsMap[EItemHealthSubType.BodyArmor]) do
        table.insert(Items, value)
      end
      if MedItemsMap[EItemHealthSubType.HelmetArmor] ~= nil then
        for index, value in ipairs(MedItemsMap[EItemHealthSubType.HelmetArmor]) do
          table.insert(Items, value)
        end
      end
    end
    if subType == EItemHealthSubType.HelmetArmor then
      for index, value in ipairs(MedItemsMap[EItemHealthSubType.HelmetArmor]) do
        table.insert(Items, value)
      end
      if MedItemsMap[EItemHealthSubType.BodyArmor] ~= nil then
        for index, value in ipairs(MedItemsMap[EItemHealthSubType.BodyArmor]) do
          table.insert(Items, value)
        end
      end
    end
  else
    Items = MedItemsMap[subType]
  end
  if Items == nil or #Items == 0 then
    self:CloseHealthItemListView()
  else
    self._wtDrugItemListView:InitItems(Items)
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 709-735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:OnWidgetAnimationFinished]
SOLHealthMainView_HD.OnWidgetAnimationFinished = function(self, animtion)
  if animtion == self.Tips_out then
    self._wtDrugItemListView:Hide()
    Module.SOLHealthSystem.Config.evtOnHDSOLHealthItemListViewClose:Invoke()
  end
  local wantUsePart = -1
  if animtion == self.Anima_RightArm then
    wantUsePart = ECharacterPart.RightArm
  elseif animtion == self.Anima_LeftArm then
    wantUsePart = ECharacterPart.LeftArm
  elseif animtion == self.Anima_RightLeg then
    wantUsePart = ECharacterPart.RightLeg
  elseif animtion == self.Anima_LeftLeg then
    wantUsePart = ECharacterPart.LeftLeg
  elseif animtion == self.Anima_head then
    wantUsePart = ECharacterPart.Head
  elseif animtion == self.Anima_Thorax then
    wantUsePart = ECharacterPart.Thorax
  elseif animtion == self.Anima_Abdomen then
    wantUsePart = ECharacterPart.Abdomen
  end
  local Widget = self._healthEffectWidgetMap[wantUsePart]
  if Widget ~= nil then
    Widget:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 736-747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:CloseHealthItemListView]
SOLHealthMainView_HD.CloseHealthItemListView = function(self, hoverView)
  Module.SOLHealthSystem.Field.hoverItemType = nil
  self:StopAnimation(self.Tips_In)
  self:PlayAnimation(self.Tips_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  if IsHD() then
    self:EnableNavigationGroup(false)
    self._bIsOpenHealthListView = false
  end
end

-- Original source @SOLHealthMainView_HD.lua, lines 750-771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthMainView_HD][string:EnableNavigationGroup]
SOLHealthMainView_HD.EnableNavigationGroup = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable == true then
    if self._wtNavGroupPop == nil then
      self._wtNavGroupPop = WidgetUtil.RegisterNavigationGroup(self._wtDrugItemListView._wtDFScrollGridBox, self._wtDrugItemListView, "Hittest")
      if self._wtNavGroupPop then
        self._wtNavGroupPop:AddNavWidgetToArray(self._wtDrugItemListView._wtDFScrollGridBox)
        self._wtNavGroupPop:MarkIsStackControlGroup()
        WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroupPop)
      end
    end
  elseif self._wtNavGroupPop ~= nil then
    WidgetUtil.RemoveNavigationGroup(self._wtDrugItemListView)
    self._wtNavGroupPop = nil
  end
end

return SOLHealthMainView_HD
