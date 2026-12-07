-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon
-- Debug sources: @ItemDetailContentWeapon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentWeapon = {}

-- Original source @ItemDetailContentWeapon.lua, lines 26-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:Ctor]
ItemDetailContentWeapon.Ctor = function(self)
  self._itemInfo = nil
  self._wtWeaponBox = self:Wnd("WeaponVerticalBox", UIWidgetBase)
  self._wtWeaponAttr = self:Wnd("DFCanvasPanel_58", UIWidgetBase)
  self._wtWeaponDropDown = UIUtil.WndDropDownBox(self, "wtWeaponDropDown", self.OnWeaponCheckedIndexChanged)
  self._wtDetailAttr = self:Wnd("WBP_DFCommonButtonV3S1", DFCommonButtonOnly)
  self._wtDetailAttr:Event("OnClicked", self.OnBtnClicked, self)
  self._wtHandlingItem = self:Wnd("WBP_ItemDetailContent_LimitGroup", UIWidgetBase)
  self._wtEffectiveRange = self:Wnd("WBP_ItemDetailContent_LimitGroup_1", UIWidgetBase)
  self._wtRecoilControlItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_2", UIWidgetBase)
  self._wtWaistItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_3", UIWidgetBase)
  self._wtStabilityItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_4", UIWidgetBase)
  self._wtHarmItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_5", UIWidgetBase)
  self._wtArmorDamageEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_4", UIWidgetBase)
  self._wtArmorDamageEffect = self._wtArmorDamageEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtFireSpeedEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect", UIWidgetBase)
  self._wtFireSpeedEffect = self._wtFireSpeedEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtBulletCapacityEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_1", UIWidgetBase)
  self._wtBulletCapacityEffect = self._wtBulletCapacityEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtFireModeEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_2", UIWidgetBase)
  self._wtFireModeEffect = self._wtFireModeEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtInitialSpeedEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_3", UIWidgetBase)
  self._wtInitialSpeedEffect = self._wtInitialSpeedEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtShotDistanceEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_5", UIWidgetBase)
  self._wtShotDistanceEffect = self._wtShotDistanceEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtArmorDamageLevel = self:Wnd("WBP_ItemDetailContent_Effect_6", UIWidgetBase)
  self._wtArmorDamageLevel:Collapsed()
  self._wtWeaponDesc = self:Wnd("wDesc", UITextBlock)
  self._wtWeaponAdaptsContent = self:Wnd("wWeaponAdaptsContent", UIWidgetBase)
  self._wtWeaponAdaptsWrapBox = self:Wnd("wWeaponAdaptsWrapBox", UIWidgetBase)
  self._wtCheckBox = self:Wnd("wtDFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtCheckBox:Event("OnCheckStateChanged", self._OnCheckStateChanged, self)
  self._wtCheckBox:SelfHitTestInvisible()
  self._bCanDragAdapter = false
  self._bAdapterCanFastUnequip = false
  self._bAdapterTipsShowBtton = false
  self._allAdapterWeakUI = {}
  self._weaponAttrOffset = nil
  self._weaponAttrAlignment = FVector2D(0, 0)
  self._weaponShowState = ItemDetailConfig.ETipsWeaponShowState.Auto
  self._isTearAdapter = false
  self._weaponTipsShowDirection = nil
  self._weaponTipsAlignWidget = nil
  self._partSocketdataContainer = RecycleContainer:NewIns(GunsmithWeaponSocketBaseData)
  self._socketArray = {}
  self._curWeaponFireTypeIndex = 0
end

-- Original source @ItemDetailContentWeapon.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:OnInitExtraData]
ItemDetailContentWeapon.OnInitExtraData = function(self, itemDetailView)
  self._itemDetailView = itemDetailView
end

-- Original source @ItemDetailContentWeapon.lua, lines 125-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:OnHideBegin]
ItemDetailContentWeapon.OnHideBegin = function(self)
  if IsHD() then
    self:RemoveShortcuts()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:OnShow]
ItemDetailContentWeapon.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailContentWeapon.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:OnHide]
ItemDetailContentWeapon.OnHide = function(self)
  self:_RemoveEventListener()
end

-- Original source @ItemDetailContentWeapon.lua, lines 140-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:OnClose]
ItemDetailContentWeapon.OnClose = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBox)
  self._allAdapterWeakUI = {}
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  if IsHD() then
    self:RemoveNavigationDetailContentWeapon()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 157-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:Destroy]
ItemDetailContentWeapon.Destroy = function(self)
  releaseobject(self._partSocketdataContainer)
  self._partSocketdataContainer = nil
  self._weaponAttribute = nil
end

-- Original source @ItemDetailContentWeapon.lua, lines 163-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_AddEventListener]
ItemDetailContentWeapon.AddEventListener = function(self)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() and Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnWeaponStoreHudOnHide:Add(ItemDetailLogic.OnWeaponStoreClose)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 169-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_RemoveEventListener]
ItemDetailContentWeapon.RemoveEventListener = function(self)
  UDFMGameHudDelegates.Get(gameIns).OnWeaponStoreHudOnHide:Remove(ItemDetailLogic.OnWeaponStoreClose)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailContentWeapon.lua, lines 174-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:OnWeaponCheckedIndexChanged]
ItemDetailContentWeapon.OnWeaponCheckedIndexChanged = function(self, idx)
  loginfo("ItemDetailContentWeapon:OnWeaponCheckedIndexChanged idx =", idx)
  if self._curWeaponFireTypeIndex ~= idx then
    self._curWeaponFireTypeIndex = idx
    local optionText = ItemDetailConfig.FireTypeList
    local fireTypeText = optionText[self._curWeaponFireTypeIndex + 1]
    self._wtWeaponDropDown:BP_SetMainTabText(fireTypeText)
    self:_SetWeaponDetail()
    self:UpdateUIByGunsmith()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 186-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_Reset]
ItemDetailContentWeapon.Reset = function(self)
  self._socketArray = {}
  self._usedAdapterWeakUIPointer = 0
  for _, weakUI in ipairs(self._allAdapterWeakUI) do
    local uIIns = getfromweak(weakUI)
    if uIIns and isvalid(uIIns) and uIIns.IsValid and uIIns:IsValid() then
      uIIns:Collapsed()
    end
  end
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  if self._partSocketdataContainer then
    self._partSocketdataContainer:Reset()
  end
  if self._wtCheckBox and self._wtCheckBox.SelfHitTestInvisible then
    self._wtCheckBox:SelfHitTestInvisible()
  end
  if self._wtWeaponDesc and self._wtWeaponDesc.SelfHitTestInvisible then
    self._wtWeaponDesc:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 207-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:Reset]
ItemDetailContentWeapon.Reset__L207_220 = function(self)
  self._bCanDragAdapter = false
  self._bAdapterCanFastUnequip = false
  self._bAdapterTipsShowBtton = false
  self._weaponAttrAlignment = FVector2D(0, 0)
  self._weaponShowState = ItemDetailConfig.ETipsWeaponShowState.Auto
  self._wtHandlingItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtEffectiveRange:SetVisibility(ESlateVisibility.Collapsed)
  self._wtRecoilControlItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtWaistItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtStabilityItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtHarmItem:SetVisibility(ESlateVisibility.Collapsed)
  self:SetWeaponTipsShowDirection(nil)
end

-- Original source @ItemDetailContentWeapon.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetItemByGunsmithDetailPreviewMainUI]
ItemDetailContentWeapon.SetItemByGunsmithDetailPreviewMainUI = function(self, bIsGunsmith)
  self._bIsGunsmith = bIsGunsmith
end

-- Original source @ItemDetailContentWeapon.lua, lines 226-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:UpdateUIByGunsmith]
ItemDetailContentWeapon.UpdateUIByGunsmith = function(self)
  if not self._bIsGunsmith then
    return
  end
  self:SetWeaponAdapterVisible(false)
end

-- Original source @ItemDetailContentWeapon.lua, lines 234-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetItem]
ItemDetailContentWeapon.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  if exArgs then
    if exArgs.bCanDragAdapter then
      self._bCanDragAdapter = exArgs.bCanDragAdapter
    end
    if exArgs.bAdapterCanFastUnequip then
      self._bAdapterCanFastUnequip = exArgs.bAdapterCanFastUnequip
    end
    if exArgs.bAdapterTipsShowBtton then
      self._bAdapterTipsShowBtton = exArgs.bAdapterTipsShowBtton
    end
    if exArgs.weaponShowState then
      self._weaponShowState = exArgs.weaponShowState
    end
  end
  self:_Reset()
  self:_InternalUpdateWeaponDropDownUI()
  self:_SetWeaponDetail()
  self:_ShowWeaponPrepare()
end

-- Original source @ItemDetailContentWeapon.lua, lines 263-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_SetWeaponDetail]
ItemDetailContentWeapon.SetWeaponDetail = function(self)
  local itemDetailField = Module.ItemDetail.Field
  local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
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
  local _, maxCarriedAmmoStr = WeaponHelperTool.GetWeaponAttMaxCarriedAmmo(weaponDataAttr)
  local initialSpeed, initialSpeedStr = WeaponHelperTool.GetFlySpeed(weaponDataAttr)
  local fireMode = WeaponHelperTool.GetFireMode(weaponDataAttr)
  local _, fireRateStr = WeaponHelperTool.GetWeaponAttFireRate(weaponDataAttr)
  local harmValue, armorDamageValue = self:CalcWeaponHarm(damage, armorDamage)
  local curBulletId = 0
  if desc then
    curBulletId = desc:GetCurrentAmmoItemId()
  end
  local StrHarmValue = tostring(harmValue)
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
  self._wtBulletCapacityEffect:SetText(clipAmmoStr)
  self._wtFireSpeedEffect:SetText(fireRateStr)
  self._wtHarmItem:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtHarmItem:SetDescText(StrHarmValue)
  self._wtHarmItem:SetProgress(math.clamp(harmValue / 100, 0, 1))
  self._wtHarmItem:SetSliderNum(harmValue)
  self._wtArmorDamageEffect:SetText(tostring(StrArmorDamageValue))
  self._wtInitialSpeedEffect:SetText(initialSpeedStr)
  local fireModeStrTable = {}
  for key, value in pairs(fireMode) do
    table.insert(fireModeStrTable, ItemDetailConfig.EFireMode[value])
  end
  if #fireModeStrTable == 1 then
    self._wtFireModeEffect:SetText(fireModeStrTable[1])
  elseif #fireModeStrTable == 2 then
    self._wtFireModeEffect:SetText(string.format(ItemDetailConfig.Loc.FireMode, fireModeStrTable[1], fireModeStrTable[2]))
  elseif 3 <= #fireModeStrTable then
    self._wtFireModeEffect:SetText(string.format(ItemDetailConfig.Loc.FireMode2, fireModeStrTable[1], fireModeStrTable[2], fireModeStrTable[3]))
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
  self._allAdapterWeakUI = {}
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
    if bInMpMode and not Facade.GameFlowManager:CheckIsInFrontEnd() then
      local function fLoadFinLogic()
        for idx, socket in ipairs(self._socketArray) do
          if socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker then
            self._usedAdapterWeakUIPointer = self._usedAdapterWeakUIPointer + 1
            
            local uIIns = getfromweak(self._allAdapterWeakUI[self._usedAdapterWeakUIPointer])
            if uIIns and isvalid(uIIns) and uIIns.IsValid and uIIns:IsValid() then
              uIIns:ReInit(socket, self._itemInfo, self)
              uIIns:SelfHitTestInvisible()
              self:_AfterLoadSubUI()
            else
              Facade.LuaFramingManager:RegisterFrameTask(self.AddAdapteImge, self, {socket})
            end
          end
        end
      end
      
      local function fLoadFinCallback(mapPath2ResIns)
        fLoadFinLogic()
      end
      
      if Facade.UIManager:CheckUIHasBeenLoaded(UIName2ID.ItemDetailAdapterItemSimple) then
        fLoadFinLogic()
      else
        Facade.UIManager:AsyncLoadUIResOnly(UIName2ID.ItemDetailAdapterItemSimple, fLoadFinCallback, nil)
      end
    else
      do
        local function fLoadFinLogic()
          for idx, socket in ipairs(self._socketArray) do
            if socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker then
              self._usedAdapterWeakUIPointer = self._usedAdapterWeakUIPointer + 1
              
              local uIIns = getfromweak(self._allAdapterWeakUI[self._usedAdapterWeakUIPointer])
              if uIIns and isvalid(uIIns) and uIIns.IsValid and uIIns:IsValid() then
                uIIns:ReInit(socket, self._itemInfo, self)
                self:OnCreateSubUIFinished(uIIns, socket)
              else
                Facade.LuaFramingManager:RegisterFrameTask(self.AddAdapteItem, self, {socket, bShowPoorWeaponInfo})
              end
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
  local penetrateLevel = WeaponHelperTool.GetPenetrateLevel(weaponDataAttr)
  penetrateLevel = setdefault(penetrateLevel, 0)
  penetrateLevel = math.ceil(penetrateLevel)
  local outStr = ""
  self._wtWeaponDesc:SelfHitTestInvisible()
  local realWeaponCfg = ItemConfigTool.GetItemConfigById(self._itemInfo:GetFeature():GetWeaponRecId())
  if realWeaponCfg then
    outStr = realWeaponCfg.description
  end
  self._wtWeaponDesc:SetText(outStr)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    self._wtArmorDamageEffectPanel:SetVisibility(ESlateVisibility.Collapsed)
    self._wtShotDistanceEffectPanel:SetVisibility(ESlateVisibility.Collapsed)
  else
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
    self._wtShotDistanceEffect:SetText(shotDistance)
    self._wtArmorDamageEffectPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtShotDistanceEffectPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  local bInGame = not Facade.GameFlowManager:CheckIsInFrontEnd()
  if bInGame then
    self._wtDetailAttr:Collapsed()
  else
    self._wtDetailAttr:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 565-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_NoWeaponPrepare]
ItemDetailContentWeapon.NoWeaponPrepare = function(self)
  loginfo("ItemDetailContentWeapon:_NoWeaponPrepare")
  for index, value in pairs(self._additionalInfo) do
    local preValue = self._namalAdditionalInfo:Get(index)
    if index == 0 then
    elseif index == 1 then
    elseif index == 2 then
      self._wtEffectiveRange:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtEffectiveRange:SetDescText(string.format(ItemDetailConfig.Loc.weaponRange, MathUtil.GetRoundingNum(value)))
      self._wtEffectiveRange:SetProgress(math.clamp(value / 150, 0, 1))
      self._wtEffectiveRange:SetSliderScope(0, 150)
      self._wtEffectiveRange:SetSliderNum(preValue)
    elseif index == 3 then
      self._wtRecoilControlItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtRecoilControlItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtRecoilControlItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtRecoilControlItem:SetSliderNum(preValue)
    elseif index == 4 then
      self._wtWaistItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtWaistItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtWaistItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtWaistItem:SetSliderNum(preValue)
    elseif index == 5 then
      self._wtHandlingItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtHandlingItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtHandlingItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtHandlingItem:SetSliderNum(preValue)
    elseif index == 6 then
      self._wtStabilityItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtStabilityItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtStabilityItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtStabilityItem:SetSliderNum(preValue)
    end
  end
  self._wtHarmItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ItemDetailContentWeapon.lua, lines 611-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetAdapterDragState]
ItemDetailContentWeapon.SetAdapterDragState = function(self, bCanDrag)
  self:_TryCallSelfWaitLoadFunc(self._SetAdapterDragState, {bCanDrag})
end

-- Original source @ItemDetailContentWeapon.lua, lines 615-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetAdapterTipsShowButtonState]
ItemDetailContentWeapon.SetAdapterTipsShowButtonState = function(self, bTipsShowBtton)
  self:_TryCallSelfWaitLoadFunc(self._SetAdapterTipsShowButtonState, {bTipsShowBtton})
end

-- Original source @ItemDetailContentWeapon.lua, lines 619-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetAdapterFastUnequipState]
ItemDetailContentWeapon.SetAdapterFastUnequipState = function(self, bCanFastUnequip)
  self:_TryCallSelfWaitLoadFunc(self._SetAdapterFastUnequipState, {bCanFastUnequip})
end

-- Original source @ItemDetailContentWeapon.lua, lines 623-631.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_SetAdapterDragState]
ItemDetailContentWeapon.SetAdapterDragState__L623_631 = function(self, bCanDrag)
  self._bCanDragAdapter = bCanDrag
  for _, weakUIIns in ipairs(self._allAdapterWeakUI) do
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns.SetDragState then
      uiIns:SetDragState(self._bCanDragAdapter)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 633-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_SetAdapterTipsShowButtonState]
ItemDetailContentWeapon.SetAdapterTipsShowButtonState__L633_641 = function(self, bTipsShowBtton)
  self._bAdapterTipsShowBtton = bTipsShowBtton
  for _, weakUIIns in ipairs(self._allAdapterWeakUI) do
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns.SetTipsShowButtonState then
      uiIns:SetTipsShowButtonState(self._bAdapterTipsShowBtton)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 643-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_SetAdapterFastUnequipState]
ItemDetailContentWeapon.SetAdapterFastUnequipState__L643_651 = function(self, bCanFastUnequip)
  self._bAdapterCanFastUnequip = bCanFastUnequip
  for _, weakUIIns in ipairs(self._allAdapterWeakUI) do
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns.SetFastUnequipState then
      uiIns:SetFastUnequipState(self._bAdapterCanFastUnequip)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 654-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetWeaponAttrOffset]
ItemDetailContentWeapon.SetWeaponAttrOffset = function(self, weaponAttrOffset, weaponAttrAlignment)
  self._weaponAttrOffset = weaponAttrOffset
  self._weaponAttrAlignment = weaponAttrAlignment
end

-- Original source @ItemDetailContentWeapon.lua, lines 660-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetWeaponShowState]
ItemDetailContentWeapon.SetWeaponShowState = function(self, showState)
  self._weaponShowState = showState
end

-- Original source @ItemDetailContentWeapon.lua, lines 664-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetWeaponAdapterVisible]
ItemDetailContentWeapon.SetWeaponAdapterVisible = function(self, bVisible)
  if bVisible then
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 673-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:HideAllTipsBtn]
ItemDetailContentWeapon.HideAllTipsBtn = function(self)
  self:_TryCallSelfWaitLoadFunc(self._HideAllTipsBtn, {})
end

-- Original source @ItemDetailContentWeapon.lua, lines 677-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_HideAllTipsBtn]
ItemDetailContentWeapon.HideAllTipsBtn__L677_684 = function(self)
  for _, weakUIIns in ipairs(self._allAdapterWeakUI) do
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns.SetCanClick then
      uiIns:SetCanClick(false)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 686-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetWeaponTipsShowDirection]
ItemDetailContentWeapon.SetWeaponTipsShowDirection = function(self, direction)
  self._weaponTipsShowDirection = direction
end

-- Original source @ItemDetailContentWeapon.lua, lines 690-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetBigTipsAlignWidget]
ItemDetailContentWeapon.SetBigTipsAlignWidget = function(self, widget)
  self._weaponTipsAlignWidget = widget
end

-- Original source @ItemDetailContentWeapon.lua, lines 694-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:CalcWeaponHarm]
ItemDetailContentWeapon.CalcWeaponHarm = function(self, damageValue, armorDamageValue)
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

-- Original source @ItemDetailContentWeapon.lua, lines 717-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:OnBtnClicked]
ItemDetailContentWeapon.OnBtnClicked = function(self)
  local bSinglePumpFireMode = self:GetSinglePumpFireMode()
  Facade.UIManager:AsyncShowUI(UIName2ID.ItemDetail_SecondWeaponDetaill, nil, nil, self._itemInfo, nil, bSinglePumpFireMode)
end

-- Original source @ItemDetailContentWeapon.lua, lines 722-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetWeaponAttrVisible]
ItemDetailContentWeapon.SetWeaponAttrVisible = function(self, bVisible)
  if bVisible then
    self._wtWeaponAttr:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtWeaponAttr:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 730-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_OnCheckStateChanged]
ItemDetailContentWeapon.OnCheckStateChanged = function(self)
  local bChecked = self._wtCheckBox:GetIsChecked()
  if bChecked then
    LogAnalysisTool.DoSendOpenUILog(LogAnalysisTool.EItemDetailFromUIType.WeaponCompared)
    self:_ShowWeaponPrepare()
  else
    self:_HideWeaponPrepare()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 741-751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_ShowWeaponPrepare]
ItemDetailContentWeapon.ShowWeaponPrepare = function(self)
  self._wtHandlingItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtEffectiveRange:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtRecoilControlItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtWaistItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtStabilityItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtHarmItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
  self._wtCheckBox:SetIsChecked(true, false)
end

-- Original source @ItemDetailContentWeapon.lua, lines 753-761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_HideWeaponPrepare]
ItemDetailContentWeapon.HideWeaponPrepare = function(self)
  self._wtHandlingItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtEffectiveRange:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtRecoilControlItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtWaistItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtStabilityItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtHarmItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtCheckBox:SetIsChecked(false, false)
end

-- Original source @ItemDetailContentWeapon.lua, lines 764-771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:BattleFieldStyle]
ItemDetailContentWeapon.BattleFieldStyle = function(self)
  if self._wtCheckBox and self._wtCheckBox.Collapsed then
    self._wtCheckBox:Collapsed()
  end
  if self._wtWeaponDesc and self._wtWeaponDesc.Collapsed then
    self._wtWeaponDesc:Collapsed()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 773-789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:OnCreateSubUIFinished]
ItemDetailContentWeapon.OnCreateSubUIFinished = function(self, itemIns, socket)
  itemIns:SetVisibility(socket:IsShowPart() and ESlateVisibility.Visible or ESlateVisibility.HitTestInvisible)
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
  self:_AfterLoadSubUI()
end

-- Original source @ItemDetailContentWeapon.lua, lines 791-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:AddAdapteItem]
ItemDetailContentWeapon.AddAdapteItem = function(self, socket, bShowPoorWeaponInfo)
  local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailAdapterItem, self._wtWeaponAdaptsWrapBox, nil, socket, self._itemInfo, self)
  if weakUIIns then
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      table.insert(self._allAdapterWeakUI, weakUIIns)
      self:OnCreateSubUIFinished(uiIns, socket)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 802-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:AddAdapteImge]
ItemDetailContentWeapon.AddAdapteImge = function(self, socket)
  local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailAdapterItemSimple, self._wtWeaponAdaptsWrapBox, nil, socket)
  if weakUIIns then
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      table.insert(self._allAdapterWeakUI, weakUIIns)
      uiIns:SelfHitTestInvisible()
      self:_AfterLoadSubUI()
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 814-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_InternalUpdateWeaponDropDownUI]
ItemDetailContentWeapon.InternalUpdateWeaponDropDownUI = function(self)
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

-- Original source @ItemDetailContentWeapon.lua, lines 828-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_InternalCanChangeFireType]
ItemDetailContentWeapon.InternalCanChangeFireType = function(self)
  local weaponID = self._itemInfo and self._itemInfo.id or 0
  return ItemDetailLogic.CanChangeFireType(weaponID)
end

-- Original source @ItemDetailContentWeapon.lua, lines 833-836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:SetFireType]
ItemDetailContentWeapon.SetFireType = function(self, weaponDesc)
  local bSinglePumpFireMode = self:GetSinglePumpFireMode()
  ItemDetailLogic.SetFireType(weaponDesc, bSinglePumpFireMode)
end

-- Original source @ItemDetailContentWeapon.lua, lines 838-840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:GetSinglePumpFireMode]
ItemDetailContentWeapon.GetSinglePumpFireMode = function(self)
  return self._curWeaponFireTypeIndex ~= 0
end

-- Original source @ItemDetailContentWeapon.lua, lines 843-854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:InitShortcuts]
ItemDetailContentWeapon.InitShortcuts = function(self)
  if not IsHD() then
    return
  end
  self:_EnableWeaponDropDownGamepadFeature()
end

-- Original source @ItemDetailContentWeapon.lua, lines 856-867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:RemoveShortcuts]
ItemDetailContentWeapon.RemoveShortcuts = function(self)
  if not IsHD() then
    return
  end
  self:_DisableWeaponDropDownGamepadFeature()
end

-- Original source @ItemDetailContentWeapon.lua, lines 869-883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:InitNavigationDetailContentWeapon]
ItemDetailContentWeapon.InitNavigationDetailContentWeapon = function(self, scrollBox)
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

-- Original source @ItemDetailContentWeapon.lua, lines 885-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:RemoveNavigationDetailContentWeapon]
ItemDetailContentWeapon.RemoveNavigationDetailContentWeapon = function(self)
  if IsHD() and self._NavGroup_VerticalBox then
    WidgetUtil.RemoveNavigationGroup(self)
    self._NavGroup_VerticalBox = nil
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 894-901.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_EnableWeaponDropDownGamepadFeature]
ItemDetailContentWeapon.EnableWeaponDropDownGamepadFeature = function(self)
  if self._wtWeaponDropDown then
    if not self._wtWeaponCheckButton then
      self._wtWeaponCheckButton = self._wtWeaponDropDown:Wnd("DFCommonCheckButton", UIWidgetBase)
    end
    self._wtWeaponCheckButton:Event("OnCheckButtonStateChanged", self._OnWeaponDropDownBoxOpenStateChanged, self)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 903-913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_DisableWeaponDropDownGamepadFeature]
ItemDetailContentWeapon.DisableWeaponDropDownGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtWeaponCheckButton then
    self._wtWeaponCheckButton:RemoveEvent("OnCheckButtonStateChanged")
  end
  self:_RemoveWeaponDropDownNavGroup()
  self:_RemoveDropDownShortcuts()
end

-- Original source @ItemDetailContentWeapon.lua, lines 916-928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_OnWeaponDropDownBoxOpenStateChanged]
ItemDetailContentWeapon.OnWeaponDropDownBoxOpenStateChanged = function(self, eCheckButtonState)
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

-- Original source @ItemDetailContentWeapon.lua, lines 930-945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_RegisterWeaponDropDownNavGroup]
ItemDetailContentWeapon.RegisterWeaponDropDownNavGroup = function(self)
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

-- Original source @ItemDetailContentWeapon.lua, lines 947-955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_RemoveWeaponDropDownNavGroup]
ItemDetailContentWeapon.RemoveWeaponDropDownNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._wtWeaponDropDown then
    WidgetUtil.RemoveNavigationGroup(self._wtWeaponDropDown)
  end
  self._WeaponDropDownListNavGroup = nil
end

-- Original source @ItemDetailContentWeapon.lua, lines 957-961.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_InitDropDownShortcuts]
ItemDetailContentWeapon.InitDropDownShortcuts = function(self)
  if not self._closeDropDownHandler then
    self._closeDropDownHandler = self:AddInputActionBinding("Back_Gamepad", EInputEvent.IE_Pressed, self._CloseDropDown, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 963-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_RemoveDropDownShortcuts]
ItemDetailContentWeapon.RemoveDropDownShortcuts = function(self)
  if self._closeDropDownHandler then
    self:RemoveInputActionBinding(self._closeDropDownHandler)
    self._closeDropDownHandler = nil
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 970-972.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentWeapon][string:_CloseDropDown]
ItemDetailContentWeapon.CloseDropDown = function(self)
  self._wtWeaponDropDown:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
end

return ItemDetailContentWeapon
