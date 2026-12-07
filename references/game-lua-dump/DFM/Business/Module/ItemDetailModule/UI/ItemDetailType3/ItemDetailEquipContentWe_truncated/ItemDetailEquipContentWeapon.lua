-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>
-- Debug sources: @ItemDetailEquipContentWeapon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquipContentWe_truncated = {}

-- Original source @ItemDetailEquipContentWeapon.lua, lines 30-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:Ctor]
ItemDetailEquipContentWe_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._wtWeaponBox = self:Wnd("WeaponVerticalBox", UIWidgetBase)
  self._wtWeaponDropDown = UIUtil.WndDropDownBox(self, "wtWeaponDropDown", self.OnWeaponCheckedIndexChanged)
  self._wtHandlingItem = self:Wnd("WBP_ItemDetailContent_LimitGroup", UIWidgetBase)
  self._wtEffectiveRangeItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_1", UIWidgetBase)
  self._wtRecoilControlItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_2", UIWidgetBase)
  self._wtWaistItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_3", UIWidgetBase)
  self._wtStabilityItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_4", UIWidgetBase)
  self._wtHarmItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_5", UIWidgetBase)
  self._wtArmorDamageEffect = self:Wnd("WBP_ItemDetailContent_Effect_4", UIWidgetBase)
  self._wtFireSpeedItem = self:Wnd("WBP_ItemDetailContent_Effect", UIWidgetBase)
  self._wtBulletCapacityItem = self:Wnd("WBP_ItemDetailContent_Effect_1", UIWidgetBase)
  self._wtFireModeItem = self:Wnd("WBP_ItemDetailContent_Effect_2", UIWidgetBase)
  self._wtInitialSpeedItem = self:Wnd("WBP_ItemDetailContent_Effect_3", UIWidgetBase)
  self._wtDetailAttr = self:Wnd("WBP_DFCommonButtonV3S1", DFCommonButtonOnly)
  self._wtDetailAttr:Event("OnClicked", self.OnBtnClicked, self)
  self._wtShotDistanceEffect = self:Wnd("WBP_ItemDetailContent_Effect_5", UIWidgetBase)
  self._wtArmorDamageLevel = self:Wnd("WBP_ItemDetailContent_Effect_6", UIWidgetBase)
  self._wtArmorDamageLevel:Collapsed()
  self._wtWeaponDesc = self:Wnd("wDesc", UITextBlock)
  self._wtWeaponRack = self:Wnd("WBP_WeaponRack", ItemDetailContentRack)
  self._wtAttrLine = self:Wnd("DFImage_65", UITextBlock)
  self._wtWeaponAdaptsContent = self:Wnd("wWeaponAdaptsContent", UIWidgetBase)
  self._wtWeaponAdaptsWrapBox = self:Wnd("wWeaponAdaptsWrapBox", UIWidgetBase)
  self._wtCheckBox = self:Wnd("wtDFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtCheckBox:Event("OnCheckStateChanged", self._OnCheckStateChanged, self)
  self._wtCheckBox:SelfHitTestInvisible()
  self._weaponAttrOffset = nil
  self._weaponAttrAlignment = FVector2D(0, 0)
  self._wtShowRealDetailBtn = self:Wnd("WBP_CommonIconCheckBox", DFCommonCheckButtonOnly)
  if self._wtShowRealDetailBtn then
    self._wtShowRealDetailBtn:Collapsed()
    self._wtShowRealDetailBtn:Event("OnCheckedBoxStateChangedNative", self.ShowRealDetail, self)
  end
  self._weaponShowState = ItemDetailConfig.ETipsWeaponShowState.Auto
  self._weaponTipsShowDirection = nil
  self._weaponTipsAlignWidget = nil
  self._weaponTipsHandle = nil
  self._bHide = nil
  self._bIsArmedForce = false
  self._fClickCallbackIns = nil
  self._partSocketdataContainer = RecycleContainer:NewIns(GunsmithWeaponSocketBaseData)
  self._socketArray = {}
  self._curWeaponFireTypeIndex = 0
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:OnShow]
ItemDetailEquipContentWe_truncated.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 133-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:OnClose]
ItemDetailEquipContentWe_truncated.OnClose = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBox)
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  if self._weaponTipsHandle then
    Module.ItemDetail:CloseItemTipsByHandle(self._weaponTipsHandle)
    self._weaponTipsHandle = nil
    return
  end
  if self._fClickCallbackIns then
    self._fClickCallbackIns = nil
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 149-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_RemoveEventListener]
ItemDetailEquipContentWe_truncated.RemoveEventListener = function(self)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 152-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_Reset]
ItemDetailEquipContentWe_truncated.Reset = function(self)
  self._socketArray = {}
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  self._partSocketdataContainer:Reset()
  self._wtAttrLine:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtWeaponDesc:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtHarmItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtHandlingItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtEffectiveRangeItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtRecoilControlItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtWaistItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtStabilityItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtArmorDamageEffect:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtFireSpeedItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtBulletCapacityItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtDetailAttr:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtShotDistanceEffect:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtCheckBox:SelfHitTestInvisible()
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 172-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:Destroy]
ItemDetailEquipContentWe_truncated.Destroy = function(self)
  releaseobject(self._partSocketdataContainer)
  self._weaponAttribute = nil
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 177-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:Reset]
ItemDetailEquipContentWe_truncated.Reset__L177_193 = function(self)
  self._weaponAttrAlignment = FVector2D(0, 0)
  self._weaponShowState = ItemDetailConfig.ETipsWeaponShowState.Auto
  self._wtHandlingItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtEffectiveRangeItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtRecoilControlItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtWaistItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtStabilityItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtHarmItem:SetVisibility(ESlateVisibility.Collapsed)
  self:SetWeaponTipsShowDirection(nil)
  self._wtArmorDamageEffect:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtFireSpeedItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtBulletCapacityItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtDetailAttr:SetVisibility(ESlateVisibility.Visible)
  self._wtShotDistanceEffect:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 195-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:OnWeaponCheckedIndexChanged]
ItemDetailEquipContentWe_truncated.OnWeaponCheckedIndexChanged = function(self, idx)
  loginfo("ItemDetailEquipContentWeapon:OnWeaponCheckedIndexChanged idx =", idx)
  if self._curWeaponFireTypeIndex ~= idx then
    self._curWeaponFireTypeIndex = idx
    local optionText = ItemDetailConfig.FireTypeList
    local fireTypeText = optionText[self._curWeaponFireTypeIndex + 1]
    self._wtWeaponDropDown:BP_SetMainTabText(fireTypeText)
    self:_SetWeaponDetail()
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 207-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:SetItem]
ItemDetailEquipContentWe_truncated.SetItem = function(self, item)
  self._itemInfo = item
  self._curWeaponFireTypeIndex = 0
  self._bIsArmedForce = ItemHelperTool.IsArmedForceUniquePropByItem(self._itemInfo)
  self:_Reset()
  self:_InternalUpdateWeaponDropDownUI()
  self:_SetWeaponDetail()
  self:_InitAttributesItem()
  self:_ShowWeaponPrepare()
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:Refresh]
ItemDetailEquipContentWe_truncated.Refresh = function(self)
  self:_SetWeaponDetail()
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 222-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_InitAttributesItem]
ItemDetailEquipContentWe_truncated.InitAttributesItem = function(self)
  self._wtEffectiveRangeItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.FireRange)
  self._wtRecoilControlItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.recoilControl)
  self._wtHandlingItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.ControlSpeed)
  self._wtStabilityItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.Control)
  self._wtWaistItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.Waist)
  self._wtHarmItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.Damage)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 231-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_SetWeaponDetail]
ItemDetailEquipContentWe_truncated.SetWeaponDetail = function(self)
  local itemDetailField = Module.ItemDetail.Field
  local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
  self._itemInfo:SetModularDescDirty(true)
  local desc = self._itemInfo:GetRawDescObj()
  if not self._weaponAttribute then
    self._weaponAttribute = FWeaponDataAttribute()
  end
  self:SetFireType(desc)
  self._weaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._weaponAttribute, desc)
  local weaponDataAttr = self._weaponAttribute
  local bPoorWeapon = weaponFeature:IsShowPoorWeapon()
  local bShowPoorWeaponInfo = self._weaponShowState == ItemDetailConfig.ETipsWeaponShowState.PoorShowDiff or self._weaponShowState == ItemDetailConfig.ETipsWeaponShowState.PoorNotShowDiff or self._weaponShowState == ItemDetailConfig.ETipsWeaponShowState.Auto and bPoorWeapon
  local poorWeaponId = weaponFeature:GetPoorWeaponId()
  local damage, poorDamage, damageStr
  damage, damageStr = WeaponHelperTool.GetWeaponAttDamge(weaponDataAttr)
  poorDamage = damage
  if 0 < poorWeaponId then
    local poorDamageStr
    poorDamage, poorDamageStr = WeaponHelperTool.GetPoorWeaponAttDamge(weaponDataAttr, poorWeaponId)
    if bShowPoorWeaponInfo then
      damageStr = poorDamageStr
    end
  end
  local armorDamage = WeaponHelperTool.GetWeaponArmorDamge(weaponDataAttr)
  local weaponPropInfo = self._itemInfo and self._itemInfo.GetRawPropInfo and self._itemInfo:GetRawPropInfo() or nil
  local _, clipAmmoStr = WeaponHelperTool.GetWeaponAttCarriedAmmoCount(weaponDataAttr, weaponPropInfo)
  local initialSpeed, initialSpeedStr = WeaponHelperTool.GetFlySpeed(weaponDataAttr)
  local fireMode = WeaponHelperTool.GetFireMode(weaponDataAttr)
  local _, fireRateStr = WeaponHelperTool.GetWeaponAttFireRate(weaponDataAttr)
  local harmValue, armorDamageValue = self:CalcWeaponHarm(damage, armorDamage)
  local curBulletId = 0
  if desc then
    curBulletId = desc:GetCurrentAmmoItemId()
  end
  local StrHarmValue = MathUtil.GetRoundingNum(harmValue)
  local StrArmorDamageValue = tostring(armorDamageValue)
  local strProjectileNum
  if self._itemInfo.itemSubType == ItemConfig.EWeaponItemType.Shotgun then
    if curBulletId ~= 0 then
      local AmmoConfig = WeaponHelperTool.GetAmmoConfig(curBulletId)
      if AmmoConfig and AmmoConfig.ProjectileNum > 1 then
        local StrVaule = tostring(AmmoConfig.ProjectileNum)
        StrVaule = string.gsub(StrVaule, "%.0+$", "")
        strProjectileNum = StrVaule
        StrHarmValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrHarmValue, strProjectileNum)
        StrArmorDamageValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrArmorDamageValue, strProjectileNum)
      end
    else
      strProjectileNum = WeaponAssemblyTool.GetProjectileNumPerShot(weaponFeature:GetWeaponRecId())
      StrHarmValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrHarmValue, strProjectileNum)
      StrArmorDamageValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrArmorDamageValue, strProjectileNum)
    end
  end
  self._wtBulletCapacityItem:SetValueText(clipAmmoStr)
  self._wtFireSpeedItem:SetValueText(fireRateStr)
  self._wtHarmItem:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtHarmItem:SetDescText(StrHarmValue)
  self._wtHarmItem:SetProgress(math.clamp(harmValue / 100, 0, 1))
  self._wtHarmItem:SetSliderNum(harmValue)
  self._wtArmorDamageEffect:SetValueText(tostring(StrArmorDamageValue))
  self._wtInitialSpeedItem:SetValueText(initialSpeedStr)
  local fireModeStrTable = {}
  for key, value in pairs(fireMode) do
    table.insert(fireModeStrTable, ItemDetailConfig.EFireMode[value])
  end
  if #fireModeStrTable == 1 then
    self._wtFireModeItem:SetValueText(fireModeStrTable[1])
  elseif #fireModeStrTable == 2 then
    self._wtFireModeItem:SetValueText(string.format(ItemDetailConfig.Loc.FireMode, fireModeStrTable[1], fireModeStrTable[2]))
  elseif 3 <= #fireModeStrTable then
    self._wtFireModeItem:SetValueText(string.format(ItemDetailConfig.Loc.FireMode2, fireModeStrTable[1], fireModeStrTable[2], fireModeStrTable[3]))
  end
  self._additionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(desc)
  local gunItem = WeaponAssemblyTool.GetPresetPreviewGunFromRecId(weaponFeature:GetPresetWeaponId())
  gunItem = gunItem or WeaponAssemblyTool.CreatePreviewPresetGun(weaponFeature:GetPresetWeaponId())
  if not gunItem then
    loginfo("Can't get gunItem, plz check")
    return
  end
  local tmpDesc = gunItem:GetModularDesc()
  self:SetFireType(tmpDesc)
  self._namalAdditionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(tmpDesc)
  self:_NoWeaponPrepare()
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBox)
  self._socketArray = {}
  local allNodeTree = UAssembleWeaponDataLibrary.GetAssemblePartNodesFromeDesc(desc)
  local allWeaponPartNodes = allNodeTree.AllNodes
  local rootNodeSocketList
  local adapterIdArray = {}
  for key, node in pairs(allWeaponPartNodes) do
    if node.NodeType == EModularPartNodeType.Adpater and 0 < node.AllSocketList:Num() then
      if rootNodeSocketList == nil then
        rootNodeSocketList = node.AllSocketList
      end
      for _, socket in pairs(node.AllSocketList) do
        local tempNode
        if 0 <= socket.AttachPartIndex then
          tempNode = allWeaponPartNodes:Get(socket.AttachPartIndex)
        end
        local luaSocket = self._partSocketdataContainer:Add()
        luaSocket:SetData(socket, tempNode, socket.flag)
        local bShowable = Module.Gunsmith:GetIsShowSocketNode(luaSocket:GetValidPartItemList())
        if luaSocket:CanBeInteraction() and bShowable then
          table.insert(self._socketArray, luaSocket)
        end
      end
    end
  end
  if #self._socketArray == 0 then
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.Collapsed)
  else
    local function getSocketIdInRootNode(nodeIdx)
      for idx, socket in ipairs(rootNodeSocketList) do
        if socket.AttachPartIndex == nodeIdx then
          return socket.SocketId
        end
      end
      return 0
    end
    
    local function sortFunc(socket1, socket2)
      if socket1:GetSocketPartType() == ItemConfig.EAdapterItemType.Attacker then
        return true
      end
      if socket2:GetSocketPartType() == ItemConfig.EAdapterItemType.Attacker then
        return false
      end
      if socket1:GetParentPartIndex() == socket2:GetParentPartIndex() then
        return socket1:GetSocketID() < socket2:GetSocketID()
      end
      if socket1:GetParentPartIndex() == 0 then
        if socket2:GetParentPartIndex() == socket1:GetAttachPartIndex() then
          return true
        end
        return socket1:GetSocketID() < getSocketIdInRootNode(socket2:GetParentPartIndex())
      end
      if socket2:GetParentPartIndex() == 0 then
        if socket1:GetParentPartIndex() == socket2:GetAttachPartIndex() then
          return false
        end
        return getSocketIdInRootNode(socket1:GetParentPartIndex()) < socket2:GetSocketID()
      end
      return getSocketIdInRootNode(socket1:GetParentPartIndex()) < getSocketIdInRootNode(socket2:GetParentPartIndex())
    end
    
    table.sort(self._socketArray, sortFunc)
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    local bInMpMode = armedForceMode == EArmedForceMode.MP
    for idx, socket in ipairs(self._socketArray) do
      if socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker and socket:IsShowPart() then
        table.insert(adapterIdArray, socket:GetAttachItemId())
      end
    end
    if not self._bIsArmedForce then
      do
        local function fLoadFinLogic()
          for idx, socket in ipairs(self._socketArray) do
            if socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker then
              Facade.LuaFramingManager:RegisterFrameTask(self.AddAdapteItem, self, {socket, bShowPoorWeaponInfo})
            end
          end
        end
        
        local function fLoadFinCallback(mapPath2ResIns)
          fLoadFinLogic()
        end
        
        if Facade.UIManager:CheckUIHasBeenLoaded(UIName2ID.ItemDetailAdapterItem) then
          fLoadFinLogic()
        else
          Facade.UIManager:AsyncLoadUIResOnly(UIName2ID.ItemDetailAdapterItem, fLoadFinCallback, nil)
        end
      end
    end
  end
  local recId = weaponFeature:GetWeaponRecId()
  local attributeConfig = WeaponHelperTool.GetWeaponAttributeConfig(recId)
  local shotDistance = ""
  if attributeConfig then
    shotDistance = attributeConfig.ShotDistance or 100
    for idx, adpaterId in ipairs(adapterIdArray) do
      local FunctionParamRow = ItemDetailLogic.GetFunctionParamByAdapterId(adpaterId)
      if FunctionParamRow then
        shotDistance = shotDistance * FunctionParamRow.Param3
      end
    end
    shotDistance = MathUtil.GetRoundingNum(shotDistance)
    shotDistance = string.format(ItemDetailConfig.Loc.weaponRange, shotDistance)
  end
  self._wtShotDistanceEffect:SetValueText(shotDistance)
  local outStr = ""
  self._wtWeaponDesc:SelfHitTestInvisible()
  local realWeaponCfg = ItemConfigTool.GetItemConfigById(self._itemInfo:GetFeature():GetWeaponRecId())
  if realWeaponCfg then
    outStr = realWeaponCfg.description
  end
  self._wtWeaponDesc:SetText(outStr)
  self:_SetWeaponRackUI()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    self._wtArmorDamageEffect:SetVisibility(ESlateVisibility.Collapsed)
    self._wtShotDistanceEffect:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtArmorDamageEffect:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtShotDistanceEffect:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  if self._bIsArmedForce then
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.Collapsed)
    self._wtCheckBox:SetVisibility(ESlateVisibility.Collapsed)
    self._wtWeaponDesc:SetVisibility(ESlateVisibility.Collapsed)
    self._wtHarmItem:SetVisibility(ESlateVisibility.Collapsed)
    self._wtHandlingItem:SetVisibility(ESlateVisibility.Collapsed)
    self._wtEffectiveRangeItem:SetVisibility(ESlateVisibility.Collapsed)
    self._wtRecoilControlItem:SetVisibility(ESlateVisibility.Collapsed)
    self._wtWaistItem:SetVisibility(ESlateVisibility.Collapsed)
    self._wtStabilityItem:SetVisibility(ESlateVisibility.Collapsed)
    self._wtArmorDamageEffect:SetVisibility(ESlateVisibility.Collapsed)
    self._wtFireSpeedItem:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBulletCapacityItem:SetVisibility(ESlateVisibility.Collapsed)
    self._wtDetailAttr:SetVisibility(ESlateVisibility.Collapsed)
    self._wtShotDistanceEffect:SetVisibility(ESlateVisibility.Collapsed)
    self._wtAttrLine:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 485-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_SetWeaponRackUI]
ItemDetailEquipContentWe_truncated.SetWeaponRackUI = function(self)
  local bUnreceived = self:IsUnreceived()
  local rawPropInfo = isvalid(self._itemInfo) and self._itemInfo.GetRawPropInfo and self._itemInfo:GetRawPropInfo() or nil
  local bHasWeaponRackData = rawPropInfo ~= nil and rawPropInfo.weapon_rack ~= nil
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local bIsSOL = armedForceMode == EArmedForceMode.SOL
  local bIsChallenge = ItemOperaTool.CheckRunSolChallengeMode()
  local bIsArena = Server.GameModeServer:IsArena()
  local bShowWeaponRack = not bUnreceived and bHasWeaponRackData and bIsSOL and not bIsChallenge and not bIsArena and Module.CollectionRoom:IsShowWeaponRackItemDetailData()
  if not bShowWeaponRack then
    self._wtWeaponRack:Collapsed()
    return
  end
  self._wtWeaponRack:SelfHitTestInvisible()
  self._wtWeaponRack:SetItem(self._itemInfo)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 502-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:IsUnreceived]
ItemDetailEquipContentWe_truncated.IsUnreceived = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.IsUnreceived
  if not bIsValid then
    return true
  end
  return self._itemInfo:IsUnreceived()
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 511-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_NoWeaponPrepare]
ItemDetailEquipContentWe_truncated.NoWeaponPrepare = function(self)
  loginfo("ItemDetailEquipContentWeapon:_NoWeaponPrepare")
  for index, value in pairs(self._additionalInfo) do
    local preValue = self._namalAdditionalInfo:Get(index) or 0
    if index == 0 then
    elseif index == 1 then
    elseif index == 2 then
      self._wtEffectiveRangeItem:SetVisibility(ESlateVisibility.HitTestInvisible)
      self._wtEffectiveRangeItem:SetDescText(string.format(ItemDetailConfig.Loc.weaponRange, MathUtil.GetRoundingNum(value)))
      self._wtEffectiveRangeItem:SetProgress(math.clamp(value / 150, 0, 1))
      self._wtEffectiveRangeItem:SetSliderScope(0, 150)
      self._wtEffectiveRangeItem:SetSliderNum(preValue)
    elseif index == 3 then
      self._wtRecoilControlItem:SetVisibility(ESlateVisibility.HitTestInvisible)
      self._wtRecoilControlItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtRecoilControlItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtRecoilControlItem:SetSliderNum(preValue)
    elseif index == 4 then
      self._wtWaistItem:SetVisibility(ESlateVisibility.HitTestInvisible)
      self._wtWaistItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtWaistItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtWaistItem:SetSliderNum(preValue)
    elseif index == 5 then
      self._wtHandlingItem:SetVisibility(ESlateVisibility.HitTestInvisible)
      self._wtHandlingItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtHandlingItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtHandlingItem:SetSliderNum(preValue)
    elseif index == 6 then
      self._wtStabilityItem:SetVisibility(ESlateVisibility.HitTestInvisible)
      self._wtStabilityItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtStabilityItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtStabilityItem:SetSliderNum(preValue)
    end
  end
  self._wtHarmItem:SetSliderVisible(ESlateVisibility.Visible)
  self:_HideCheckBoxButton(self._bHide)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 552-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_HideCheckBoxButton]
ItemDetailEquipContentWe_truncated.HideCheckBoxButton = function(self, bHide)
  local isHide = setdefault(bHide, false)
  if isHide then
    if self._wtShowRealDetailBtn then
      self._wtShowRealDetailBtn:Collapsed()
    end
  elseif self._wtShowRealDetailBtn then
    self._wtShowRealDetailBtn:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 566-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:SetWeaponAttrOffset]
ItemDetailEquipContentWe_truncated.SetWeaponAttrOffset = function(self, weaponAttrOffset, weaponAttrAlignment)
  self._weaponAttrOffset = weaponAttrOffset
  self._weaponAttrAlignment = weaponAttrAlignment
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 572-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:SetWeaponShowState]
ItemDetailEquipContentWe_truncated.SetWeaponShowState = function(self, showState)
  self._weaponShowState = showState
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 576-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:SetWeaponAdapterVisible]
ItemDetailEquipContentWe_truncated.SetWeaponAdapterVisible = function(self, bVisible)
  if bVisible then
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 584-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:SetWeaponTipsShowDirection]
ItemDetailEquipContentWe_truncated.SetWeaponTipsShowDirection = function(self, direction)
  self._weaponTipsShowDirection = direction
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 588-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:SetBigTipsAlignWidget]
ItemDetailEquipContentWe_truncated.SetBigTipsAlignWidget = function(self, widget)
  self._weaponTipsAlignWidget = widget
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 592-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:ShowRealDetail]
ItemDetailEquipContentWe_truncated.ShowRealDetail = function(self, bChecked)
  logerror("SunBillowsTest")
  if self._fClickCallbackIns then
    self._fClickCallbackIns(bChecked)
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 599-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:BindClickCallback]
ItemDetailEquipContentWe_truncated.BindClickCallback = function(self, fClickCallbackIns)
  self._fClickCallbackIns = fClickCallbackIns
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 603-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:SetIsChecked]
ItemDetailEquipContentWe_truncated.SetIsChecked = function(self, bIsChecked)
  if self._wtShowRealDetailBtn then
    self._wtShowRealDetailBtn:SetIsChecked(bIsChecked)
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 609-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:CalcWeaponHarm]
ItemDetailEquipContentWe_truncated.CalcWeaponHarm = function(self, damageValue, armorDamageValue)
  local curBulletId
  local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:GetRawDescObj() then
    curBulletId = weaponFeature:GetRawDescObj():GetCurrentAmmoItemId()
  else
    return damageValue, armorDamageValue
  end
  local harmValue = damageValue
  local armorDamageValue = armorDamageValue
  if curBulletId ~= 0 then
    local bulletCfg = WeaponHelperTool.GetAmmoConfig(curBulletId)
    if bulletCfg then
      harmValue = harmValue * bulletCfg.DamageRate
      armorDamageValue = armorDamageValue * bulletCfg.ArmorDamageRate
    end
  end
  return math.round(harmValue), math.round(armorDamageValue)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 632-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:OnBtnClicked]
ItemDetailEquipContentWe_truncated.OnBtnClicked = function(self)
  local bSinglePumpFireMode = self:GetSinglePumpFireMode()
  Facade.UIManager:AsyncShowUI(UIName2ID.ItemDetail_SecondWeaponDetaill, nil, nil, self._itemInfo, nil, bSinglePumpFireMode)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 637-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_OnCheckStateChanged]
ItemDetailEquipContentWe_truncated.OnCheckStateChanged = function(self)
  local bChecked = self._wtCheckBox:GetIsChecked()
  if bChecked then
    LogAnalysisTool.DoSendOpenUILog(LogAnalysisTool.EItemDetailFromUIType.WeaponCompared)
    self:_ShowWeaponPrepare()
  else
    self:_HideWeaponPrepare()
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 648-656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_ShowWeaponPrepare]
ItemDetailEquipContentWe_truncated.ShowWeaponPrepare = function(self)
  self._wtHandlingItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtEffectiveRangeItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtRecoilControlItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtWaistItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtStabilityItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtHarmItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtCheckBox:SetIsChecked(true, false)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 658-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_HideWeaponPrepare]
ItemDetailEquipContentWe_truncated.HideWeaponPrepare = function(self)
  self._wtHandlingItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtEffectiveRangeItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtRecoilControlItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtWaistItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtStabilityItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtHarmItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtCheckBox:SetIsChecked(false, false)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 668-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:AddAdapteItem]
ItemDetailEquipContentWe_truncated.AddAdapteItem = function(self, socket, bShowPoorWeaponInfo)
  local function OnGetSubUIFinished(itemIns)
    itemIns:SetVisibility(ESlateVisibility.Visible)
    
    itemIns:SetDragState(self._bCanDragAdapter)
    itemIns:SetTipsShowButtonState(self._bAdapterTipsShowBtton)
    itemIns:SetFastUnequipState(self._bAdapterCanFastUnequip)
    itemIns:SetOnPoorWeapon(bShowPoorWeaponInfo)
    itemIns:SetSizeSmall()
    itemIns:SetTitleVisible(false)
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    if armedForceMode == EArmedForceMode.MP then
      itemIns._wtQualityBp:SetVisibility(ESlateVisibility.Collapsed)
    end
  end

  local function OnCreateSubUIFinished(itemIns)
    OnGetSubUIFinished(itemIns)
    self:_AfterLoadSubUI()
  end

  local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailAdapterItem, self._wtWeaponAdaptsWrapBox, nil, socket, self._itemInfo, self)
  if weakUIIns then
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      OnCreateSubUIFinished(uiIns)
    end
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 716-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:InitShortcuts]
ItemDetailEquipContentWe_truncated.InitShortcuts = function(self)
  if not IsHD() then
    return
  end
  self:_EnableWeaponDropDownGamepadFeature()
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 729-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:RemoveShortcuts]
ItemDetailEquipContentWe_truncated.RemoveShortcuts = function(self)
  if not IsHD() then
    return
  end
  self:_DisableWeaponDropDownGamepadFeature()
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 742-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:InitNavigationDetailContentWeapon]
ItemDetailEquipContentWe_truncated.InitNavigationDetailContentWeapon = function(self, scrollBox)
  if not IsHD() then
    return
  end
  if not self._NavGroup_VerticalBox then
    self._NavGroup_VerticalBox = WidgetUtil.RegisterNavigationGroup(self._wtWeaponBox, self, "Hittest")
    if self._NavGroup_VerticalBox then
      self._NavGroup_VerticalBox:AddNavWidgetToArray(self._wtWeaponBox)
      if scrollBox then
        self._NavGroup_VerticalBox:SetScrollRecipient(scrollBox)
      end
    end
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 758-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:RemoveNavigationDetailContentWeapon]
ItemDetailEquipContentWe_truncated.RemoveNavigationDetailContentWeapon = function(self)
  if IsHD() and self._NavGroup_VerticalBox then
    WidgetUtil.RemoveNavigationGroup(self)
    self._NavGroup_VerticalBox = nil
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 767-774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_EnableWeaponDropDownGamepadFeature]
ItemDetailEquipContentWe_truncated.EnableWeaponDropDownGamepadFeature = function(self)
  if self._wtWeaponDropDown then
    if not self._wtWeaponCheckButton then
      self._wtWeaponCheckButton = self._wtWeaponDropDown:Wnd("DFCommonCheckButton", UIWidgetBase)
    end
    self._wtWeaponCheckButton:Event("OnCheckButtonStateChanged", self._OnWeaponDropDownBoxOpenStateChanged, self)
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 776-785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_DisableWeaponDropDownGamepadFeature]
ItemDetailEquipContentWe_truncated.DisableWeaponDropDownGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtWeaponCheckButton then
    self._wtWeaponCheckButton:RemoveEvent("OnCheckButtonStateChanged")
  end
  self:_RemoveWeaponDropDownNavGroup()
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 788-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_OnWeaponDropDownBoxOpenStateChanged]
ItemDetailEquipContentWe_truncated.OnWeaponDropDownBoxOpenStateChanged = function(self, eCheckButtonState)
  if not IsHD() then
    return
  end
  if eCheckButtonState == ECheckButtonState.UncheckedPressed then
    self:_RegisterWeaponDropDownNavGroup()
    self:_InitDropDownShortcuts()
  elseif eCheckButtonState == ECheckButtonState.Unchecked then
    self:_RemoveWeaponDropDownNavGroup()
    self:_RemoveDropDownShortcuts()
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 802-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_RegisterWeaponDropDownNavGroup]
ItemDetailEquipContentWe_truncated.RegisterWeaponDropDownNavGroup = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if not self._WeaponDropDownListNavGroup then
    if self._wtWeaponDropDown and self._wtWeaponDropDown.ScrollGridBox then
      self._WeaponDropDownListNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtWeaponDropDown.ScrollGridBox, self._wtWeaponDropDown, "Hittest")
    end
    if self._WeaponDropDownListNavGroup then
      self._WeaponDropDownListNavGroup:AddNavWidgetToArray(self._wtWeaponDropDown.ScrollGridBox)
      self._WeaponDropDownListNavGroup:SetScrollRecipient(self._wtWeaponDropDown.ScrollGridBox)
      self._WeaponDropDownListNavGroup:MarkIsStackControlGroup()
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._WeaponDropDownListNavGroup)
    end
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 819-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_RemoveWeaponDropDownNavGroup]
ItemDetailEquipContentWe_truncated.RemoveWeaponDropDownNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._wtWeaponDropDown then
    WidgetUtil.RemoveNavigationGroup(self._wtWeaponDropDown)
  end
  self._WeaponDropDownListNavGroup = nil
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 829-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_InitDropDownShortcuts]
ItemDetailEquipContentWe_truncated.InitDropDownShortcuts = function(self)
  if not self._closeDropDownHandler then
    self._closeDropDownHandler = self:AddInputActionBinding("Back_Gamepad", EInputEvent.IE_Pressed, self._CloseDropDown, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 835-840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_RemoveDropDownShortcuts]
ItemDetailEquipContentWe_truncated.RemoveDropDownShortcuts = function(self)
  if self._closeDropDownHandler then
    self:RemoveInputActionBinding(self._closeDropDownHandler)
    self._closeDropDownHandler = nil
  end
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 842-844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_CloseDropDown]
ItemDetailEquipContentWe_truncated.CloseDropDown = function(self)
  self._wtWeaponDropDown:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 848-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_InternalUpdateWeaponDropDownUI]
ItemDetailEquipContentWe_truncated.InternalUpdateWeaponDropDownUI = function(self)
  local bShow = self:_InternalCanChangeFireType()
  self._wtWeaponDropDown:SetActive(bShow)
  if not bShow then
    return
  end
  local optionText = ItemDetailConfig.FireTypeList
  UIUtil.InitDropDownBox(self._wtWeaponDropDown, optionText, {}, self._curWeaponFireTypeIndex)
  self._wtWeaponDropDown:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
  local defaultText = optionText[self._curWeaponFireTypeIndex + 1]
  self._wtWeaponDropDown:BP_SetMainTabText(defaultText)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 862-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:_InternalCanChangeFireType]
ItemDetailEquipContentWe_truncated.InternalCanChangeFireType = function(self)
  local weaponID = self._itemInfo and self._itemInfo.id or 0
  return ItemDetailLogic.CanChangeFireType(weaponID)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 867-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:SetFireType]
ItemDetailEquipContentWe_truncated.SetFireType = function(self, weaponDesc)
  local bSinglePumpFireMode = self:GetSinglePumpFireMode()
  ItemDetailLogic.SetFireType(weaponDesc, bSinglePumpFireMode)
end

-- Original source @ItemDetailEquipContentWeapon.lua, lines 872-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentWe<truncated>][string:GetSinglePumpFireMode]
ItemDetailEquipContentWe_truncated.GetSinglePumpFireMode = function(self)
  return self._curWeaponFireTypeIndex ~= 0
end

return ItemDetailEquipContentWe_truncated
