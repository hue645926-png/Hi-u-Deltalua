-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>
-- Debug sources: @ItemDetailContentAdapterDetail.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentAdapter_truncated = {}

-- Original source @ItemDetailContentAdapterDetail.lua, lines 38-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:Ctor]
ItemDetailContentAdapter_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._wtWeaponDropDown = UIUtil.WndDropDownBox(self, "wtWeaponDropDown", self.OnWeaponCheckedIndexChanged)
  self._wtWeaponName = self:Wnd("wNameLabel", UITextBlock)
  self._wtHarmItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_5", UIWidgetBase)
  self._wtEffectiveRangeItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_1", UIWidgetBase)
  self._wtRecoilControlItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_2", UIWidgetBase)
  self._wtHandlingItem = self:Wnd("WBP_ItemDetailContent_LimitGroup", UIWidgetBase)
  self._wtWaistItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_3", UIWidgetBase)
  self._wtStabilityItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_4", UIWidgetBase)
  self._wtDetailAttr = self:Wnd("WBP_DFCommonButtonV3S1", DFCommonButtonOnly)
  self._wtDetailAttr:Event("OnClicked", self.OnBtnClicked, self)
  self._wtArmorDamageEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_4", UIWidgetBase)
  self._wtArmorDamageEffect = self._wtArmorDamageEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtArmorDamageEffect:SelfHitTestInvisible()
  self._wtArmorDamageLevel = self:Wnd("WBP_ItemDetailContent_Effect_5", UIWidgetBase)
  self._wtArmorDamageLevel:Collapsed()
  self._wtFireSpeedEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect", UIWidgetBase)
  self._wtFireSpeedEffect = self:Wnd("WBP_ItemDetailContent_Effect", UIWidgetBase):Wnd("DFTextBlock", UITextBlock)
  self._wtBulletCapacityEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_1", UIWidgetBase)
  self._wtBulletCapacityEffect = self:Wnd("WBP_ItemDetailContent_Effect_1", UIWidgetBase):Wnd("DFTextBlock", UITextBlock)
  self._wtFireModeEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_2", UIWidgetBase)
  self._wtFireModeEffect = self:Wnd("WBP_ItemDetailContent_Effect_2", UIWidgetBase):Wnd("DFTextBlock", UITextBlock)
  self._wtInitialSpeedEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_3", UIWidgetBase)
  self._wtInitialSpeedEffect = self:Wnd("WBP_ItemDetailContent_Effect_3", UIWidgetBase):Wnd("DFTextBlock", UITextBlock)
  self._wtShotDistanceEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_6", UIWidgetBase)
  self._wtShotDistanceEffect = self._wtShotDistanceEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtDesc = self:Wnd("wDesc", UITextBlock)
  self._wtCheckBox = self:Wnd("wtDFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtCheckBox:Event("OnCheckStateChanged", self._OnCheckStateChanged, self)
  self._itemUIDataContainerOnRemove = ItemUIDataContainer:NewIns(GunsmithSceneSocketItemUIData)
  self._wtWeaponAdaptsWrapBoxOnRemove = self:Wnd("wWeaponAdaptsWrapBox", UIWidgetBase)
  self._wtWeaponAdaptsWrapBoxOnRemovePanel = self:Wnd("wWeaponAdaptsContent", UIWidgetBase)
  self._itemUIDataContainerOnAdd = ItemUIDataContainer:NewIns(GunsmithSceneSocketItemUIData)
  self._wtWeaponAdaptsWrapBoxOnAdd = self:Wnd("wWeaponAdaptsWrapBox_1", UIWidgetBase)
  self._wtWeaponAdaptsWrapBoxOnAddPanel = self:Wnd("wWeaponAdaptsContent_1", UIWidgetBase)
  self._partSocketdataContainer = RecycleContainer:NewIns(GunsmithWeaponSocketBaseData)
  self._curWeaponFireTypeIndex = 0
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 126-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:OnShow]
ItemDetailContentAdapter_truncated.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:OnHide]
ItemDetailContentAdapter_truncated.OnHide = function(self)
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 145-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_Reset]
ItemDetailContentAdapter_truncated.Reset = function(self)
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  self._partSocketdataContainer:Reset()
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 150-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:OnWeaponCheckedIndexChanged]
ItemDetailContentAdapter_truncated.OnWeaponCheckedIndexChanged = function(self, idx)
  loginfo("ItemDetailContentWeapon:OnWeaponCheckedIndexChanged idx =", idx)
  if self._curWeaponFireTypeIndex ~= idx then
    self._curWeaponFireTypeIndex = idx
    local optionText = ItemDetailConfig.FireTypeList
    local fireTypeText = optionText[self._curWeaponFireTypeIndex + 1]
    self._wtWeaponDropDown:BP_SetMainTabText(fireTypeText)
    local preview = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
    local snapshot = GunsmithUIContextLogic.GetWeaponDescription4Backup()
    self:Diff(preview, snapshot)
    self:_ShowWeaponPrepare()
  end
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 166-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:SetItem]
ItemDetailContentAdapter_truncated.SetItem = function(self, item)
  self._itemInfo = item
  self._curWeaponFireTypeIndex = 0
  local preview = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local snapshot = GunsmithUIContextLogic.GetWeaponDescription4Backup()
  self:_Reset()
  self:Diff(preview, snapshot)
  self:_ShowWeaponPrepare()
  self:_InternalUpdateWeaponDropDownUI()
  self:_ShowChangedAdapter(preview, snapshot)
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 178-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_ShowChangedAdapter]
ItemDetailContentAdapter_truncated.ShowChangedAdapter = function(self, lhsWeaponDesc, rhsWeaponDesc)
  Module.Gunsmith:GetAddSocketItemUIData(self._itemUIDataContainerOnAdd)
  Module.Gunsmith:GetRemoveSocketItemUIData(self._itemUIDataContainerOnRemove)
  if self._itemUIDataContainerOnAdd:GetCount() > 0 then
    self._wtWeaponAdaptsWrapBoxOnAddPanel:SelfHitTestInvisible()
  else
    self._wtWeaponAdaptsWrapBoxOnAddPanel:Collapsed()
  end
  if self._itemUIDataContainerOnRemove:GetCount() > 0 then
    self._wtWeaponAdaptsWrapBoxOnRemovePanel:SelfHitTestInvisible()
  else
    self._wtWeaponAdaptsWrapBoxOnRemovePanel:Collapsed()
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBoxOnRemove)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBoxOnAdd)
  local allNodeTreeOnAdd = UAssembleWeaponDataLibrary.GetAssemblePartNodesFromeDesc(lhsWeaponDesc)
  local allNodeTreeOnRemove = UAssembleWeaponDataLibrary.GetAssemblePartNodesFromeDesc(rhsWeaponDesc)
  local allWeaponPartNodesOnAdd = allNodeTreeOnAdd.AllNodes
  local allWeaponPartNodesOnRemove = allNodeTreeOnRemove.AllNodes
  local socketArrayOnAdd = {}
  local socketArrayOnRemove = {}

  local function getSocketIdInRootNode(nodeIdx)
    if rootNodeSocketList then
      for idx, socket in ipairs(rootNodeSocketList) do
        if socket.AttachPartIndex == nodeIdx then
          return socket.SocketId
        end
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

  for index = 1, self._itemUIDataContainerOnAdd:GetCount() do
    local gunsocketData = self._itemUIDataContainerOnAdd:Get(index)
    if gunsocketData then
      local socket = gunsocketData:GetSocketData():GetSocket()
      local tempNode
      if socket.AttachPartIndex >= 0 then
        tempNode = allWeaponPartNodesOnAdd:Get(socket.AttachPartIndex)
      end
      local luaSocket = self._partSocketdataContainer:Add()
      luaSocket:SetData(socket, tempNode, socket.flag)
      local bShowable = Module.Gunsmith:GetIsShowSocketNode(luaSocket:GetValidPartItemList())
      if luaSocket:CanBeInteraction() and bShowable then
        table.insert(socketArrayOnAdd, luaSocket)
      end
    end
  end
  if #socketArrayOnAdd == 0 then
    self._wtWeaponAdaptsWrapBoxOnAddPanel:Collapsed()
  else
    table.sort(socketArrayOnAdd, sortFunc)
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    local bInMpMode = armedForceMode == EArmedForceMode.MP
    
    local function fLoadFinLogic()
      for idx, socket in ipairs(socketArrayOnAdd) do
        if socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker then
          Facade.LuaFramingManager:RegisterFrameTask(self.AddAdapteItem, self, {
            socket,
            self._wtWeaponAdaptsWrapBoxOnAdd
          })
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
  for index = 1, self._itemUIDataContainerOnRemove:GetCount() do
    local gunsocketData = self._itemUIDataContainerOnRemove:Get(index)
    if gunsocketData then
      local socket = gunsocketData:GetSocketData():GetSocket()
      local tempNode
      if socket.AttachPartIndex >= 0 then
        tempNode = allWeaponPartNodesOnRemove:Get(socket.AttachPartIndex)
      end
      local luaSocket = self._partSocketdataContainer:Add()
      luaSocket:SetData(socket, tempNode, socket.flag)
      local bShowable = Module.Gunsmith:GetIsShowSocketNode(luaSocket:GetValidPartItemList())
      if luaSocket:CanBeInteraction() and bShowable then
        table.insert(socketArrayOnRemove, luaSocket)
      end
    end
  end
  if #socketArrayOnRemove == 0 then
    self._wtWeaponAdaptsWrapBoxOnRemovePanel:Collapsed()
  else
    table.sort(socketArrayOnRemove, sortFunc)
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    local bInMpMode = armedForceMode == EArmedForceMode.MP
    
    local function fLoadFinLogic()
      for idx, socket in ipairs(socketArrayOnRemove) do
        if socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker then
          Facade.LuaFramingManager:RegisterFrameTask(self.AddAdapteItem, self, {
            socket,
            self._wtWeaponAdaptsWrapBoxOnRemove
          })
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

-- Original source @ItemDetailContentAdapterDetail.lua, lines 329-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:OnClose]
ItemDetailContentAdapter_truncated.OnClose = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBoxOnAdd)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBoxOnRemove)
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 335-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:AddAdapteItem]
ItemDetailContentAdapter_truncated.AddAdapteItem = function(self, socket, parent)
  local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailAdapterItem, parent)
  if weakUIIns then
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:SetVisibility(socket:IsShowPart() and ESlateVisibility.Visible or ESlateVisibility.HitTestInvisible)
      uiIns:SetDragState(false)
      uiIns:SetTipsShowButtonState(false)
      uiIns:SetFastUnequipState(false)
      uiIns:SetOnPoorWeapon(false)
      uiIns:OnlyShowDataInit(socket)
    end
  end
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 350-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:Destroy]
ItemDetailContentAdapter_truncated.Destroy = function(self)
  self._lhsWeaponAttribute = nil
  self._rhsWeaponAttribute = nil
  releaseobject(self._partSocketdataContainer)
  self._partSocketdataContainer = nil
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 360-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:Diff]
ItemDetailContentAdapter_truncated.Diff = function(self, lhsWeaponDesc, rhsWeaponDesc)
  if not self._lhsWeaponAttribute then
    self._lhsWeaponAttribute = FWeaponDataAttribute()
  end
  if not self._rhsWeaponAttribute then
    self._rhsWeaponAttribute = FWeaponDataAttribute()
  end
  self:SetFireType(lhsWeaponDesc)
  self:SetFireType(rhsWeaponDesc)
  self._lhsWeaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._lhsWeaponAttribute, lhsWeaponDesc)
  self._rhsWeaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._rhsWeaponAttribute, rhsWeaponDesc)
  local lhsWeaponDataAttr = self._lhsWeaponAttribute
  local rhsWeaponDataAttr = self._rhsWeaponAttribute
  self._preDataAttr = lhsWeaponDataAttr
  self._DataAttr = rhsWeaponDataAttr
  local weaponID = lhsWeaponDataAttr.RecId
  self.recId = weaponID
  self._allDisplayAttributeItemRow = UWeaponAttributeDetailDisplayManager.Get():GetGunNewDisplayAttributeDetail(weaponID)
  self._preAdditionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(lhsWeaponDesc)
  self._additionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(rhsWeaponDesc)
  self._attributeMap = WeaponHelperTool.GetWeaponAttributeDetailValues(lhsWeaponDataAttr)
  self._attributeDiffMap = WeaponHelperTool.GetWeaponAttributeDetailValues(rhsWeaponDataAttr)
  local name = ItemConfigTool.GetItemName(weaponID)
  self._wtWeaponName:SetText(name)
  self:InitAttributeDiffDetail()
  local itemTable = ItemConfigTool.GetItemConfigById(weaponID)
  if itemTable then
    local outStr = itemTable.Description
    if not type(outStr) == "string" then
      outStr = tostring(outStr)
    end
    self._wtDesc:SetText(outStr)
    self._wtDesc:SetVisibility(ESlateVisibility.HitTestInvisible)
  end
  local damage, damageStr = WeaponHelperTool.GetWeaponAttDamge(lhsWeaponDataAttr)
  local armorDamage = WeaponHelperTool.GetWeaponArmorDamge(lhsWeaponDataAttr)
  local _, clipAmmoStr = WeaponHelperTool.GetWeaponAttCarriedAmmoCount(lhsWeaponDataAttr)
  local _, maxCarriedAmmoStr = WeaponHelperTool.GetWeaponAttMaxCarriedAmmo(lhsWeaponDataAttr)
  local initialSpeed, initialSpeedStr = WeaponHelperTool.GetFlySpeed(lhsWeaponDataAttr)
  local fireMode = WeaponHelperTool.GetFireMode(lhsWeaponDataAttr)
  local _, fireRateStr = WeaponHelperTool.GetWeaponAttFireRate(lhsWeaponDataAttr)
  local curBulletId = lhsWeaponDesc:GetCurrentAmmoItemId()
  local harmValue, armorDamageValue = self:CalcWeaponHarm(damage, armorDamage, curBulletId)
  local StrHarmValue = tostring(harmValue)
  local StrArmorDamageValue = tostring(armorDamageValue)
  local strProjectileNum
  if itemTable and ItemHelperTool.GetSubTypeById(self.recId) == ItemConfig.EWeaponItemType.Shotgun then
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
      strProjectileNum = WeaponAssemblyTool.GetProjectileNumPerShot(self.recId)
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
  local allNodeTree = UAssembleWeaponDataLibrary.GetAssemblePartNodesFromeDesc(lhsWeaponDesc)
  local allWeaponPartNodes = allNodeTree.AllNodes
  local socketArray = {}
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
          table.insert(socketArray, luaSocket)
        end
      end
    end
  end
  if #socketArray ~= 0 then
    for idx, socket in ipairs(socketArray) do
      if socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker and socket:IsShowPart() then
        table.insert(adapterIdArray, socket:GetAttachItemId())
      end
    end
  end
  local attributeConfig = WeaponHelperTool.GetWeaponAttributeConfig(self.recId)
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
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    self._wtArmorDamageEffectPanel:SetVisibility(ESlateVisibility.Collapsed)
    self._wtShotDistanceEffectPanel:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtArmorDamageEffectPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtShotDistanceEffectPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 605-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:SetWeaponInfo]
ItemDetailContentAdapter_truncated.SetWeaponInfo = function(self)
  if not self._preAdditionalInfo or not self._additionalInfo then
    logerror("ItemDetailContentAdapterDetail:SetWeaponInfo(): not self._preAdditionalInfo or not self._additionalInfo ", debug.traceback())
    return
  end
  for index, value in pairs(self._preAdditionalInfo) do
    local preValue = self._additionalInfo:Get(index)
    if index == 0 then
    elseif index == 1 then
    elseif index == 2 then
      self._wtEffectiveRangeItem:SelfHitTestInvisible()
      self._wtEffectiveRangeItem:SetDescText(string.format(ItemDetailConfig.Loc.weaponRange, MathUtil.GetRoundingNum(value)))
      self._wtEffectiveRangeItem:SetCompareProgress(preValue / 150, value / 150)
      self._wtEffectiveRangeItem:SetAttrDiffValue(value, preValue, nil, ItemDetailConfig.Loc.MeterUnit)
    elseif index == 3 then
      self._wtRecoilControlItem:SelfHitTestInvisible()
      self._wtRecoilControlItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtRecoilControlItem:SetCompareProgress(preValue / 100, value / 100)
      self._wtRecoilControlItem:SetAttrDiffValue(value, preValue)
    elseif index == 4 then
      self._wtWaistItem:SelfHitTestInvisible()
      self._wtWaistItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtWaistItem:SetCompareProgress(preValue / 100, value / 100)
      self._wtWaistItem:SetAttrDiffValue(value, preValue)
    elseif index == 5 then
      self._wtHandlingItem:SelfHitTestInvisible()
      self._wtHandlingItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtHandlingItem:SetCompareProgress(preValue / 100, value / 100)
      self._wtHandlingItem:SetAttrDiffValue(value, preValue)
    elseif index == 6 then
      self._wtStabilityItem:SelfHitTestInvisible()
      self._wtStabilityItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtStabilityItem:SetCompareProgress(preValue / 100, value / 100)
      self._wtStabilityItem:SetAttrDiffValue(value, preValue)
    end
  end
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 649-752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:InitAttributeDiffDetail]
ItemDetailContentAdapter_truncated.InitAttributeDiffDetail = function(self)
  local EWeaponAttribute = {
    Damage = "Damage",
    EffectiveRange = "EffectiveRange",
    RecoilControl = "RecoilControl",
    WaistShot = "WaistShot",
    Handling = "Handling",
    Stability = "Stability",
    ClipAmmo = "ClipAmmo",
    FireRate = "FireRate",
    FireSpeed = "BulletFlySpeed"
  }
  self:SetWeaponInfo()
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 754-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_GetAttriValue]
ItemDetailContentAdapter_truncated.GetAttriValue = function(self, attriId)
  local mainValue = self._attributeMap:Get(attriId)
  return mainValue or 0
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 759-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_GetDiffAttriValue]
ItemDetailContentAdapter_truncated.GetDiffAttriValue = function(self, attriId)
  if self._attributeDiffMap == nil then
    return nil
  end
  local mainValue = self._attributeDiffMap:Get(attriId)
  return mainValue or 0
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 773-808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:OnClickDetialItem]
ItemDetailContentAdapter_truncated.OnClickDetialItem = function(self, uiItem, attributeId)
  local value = self._attributeMap:Get(attributeId)
  local value = self:_GetAttriValue(attributeId)
  local title
  local tipsData = {}
  local attributeDetailRow = UWeaponAttributeDetailManager:Get():GetRow(attributeId)
  local titleValueStr = attributeDetailRow.DetailName .. "："
  local currentTxtValueStr = ""
  local valueStr = WeaponAttributeDetailLogic.GetValueStr(value, attributeDetailRow)
  if WeaponAttributeDetailLogic.IsValueLimited(self.recId, value, attributeDetailRow) then
    currentTxtValueStr = string.format("<customstyle size=\"Size_TinyContent01\" color=\"Color_Highlight01\">%s</>", valueStr)
  else
    currentTxtValueStr = string.format("<customstyle size=\"Size_TinyContent01\" color=\"Color_Highlight01\">%s</>", valueStr)
  end
  title = titleValueStr .. currentTxtValueStr
  local bHasLimit, limitValue = UWeaponAttributeLimitManager.BPGetInstance():GetAttriValueByName(self.recId, attributeDetailRow.AttrDetailId, 0)
  local limitValueStr = WeaponAttributeDetailLogic.GetValueStr(limitValue, attributeDetailRow)
  local str01 = string.format(attributeDetailRow.Desc01, valueStr)
  local str02 = string.format(attributeDetailRow.Desc02, limitValueStr)
  if not string.isempty(str01) then
    table.insert(tipsData, {
      contentType = ETipsContentType.OnlyText,
      desc = str01
    })
  end
  if not string.isempty(str02) then
    table.insert(tipsData, {
      contentType = ETipsContentType.OnlyText,
      desc = str02
    })
  end
  Module.ItemDetail:OpenItemCommonMiniTips(uiItem, uiItem, title, nil, tipsData, true)
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 811-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_GetpreAttriValueByattrName]
ItemDetailContentAdapter_truncated.GetpreAttriValueByattrName = function(self, attrName)
  local mainValue = UWeaponDisplayUtil.CalcAttributeDetailValue(attrName, self._preDataAttr)
  return mainValue
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 817-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_GetAttriValueByattrName]
ItemDetailContentAdapter_truncated.GetAttriValueByattrName = function(self, attrName)
  local mainValue = UWeaponDisplayUtil.CalcAttributeDetailValue(attrName, self._DataAttr)
  return mainValue
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 822-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:OnBtnClicked]
ItemDetailContentAdapter_truncated.OnBtnClicked = function(self)
  local bSinglePumpFireMode = self:GetSinglePumpFireMode()
  Facade.UIManager:AsyncShowUI(UIName2ID.ItemDetail_SecondWeaponDetaill, nil, nil, self._itemInfo, true, bSinglePumpFireMode)
  LogAnalysisTool.SignButtonClicked(Module.Gunsmith.Config.Const.GUNSMITH_PARTMAINUI_DETAIL_BUTTON_ID)
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 828-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_OnCheckStateChanged]
ItemDetailContentAdapter_truncated.OnCheckStateChanged = function(self)
  local bChecked = self._wtCheckBox:GetIsChecked()
  if bChecked then
    LogAnalysisTool.DoSendOpenUILog(LogAnalysisTool.EItemDetailFromUIType.WeaponCompared)
    self:_ShowWeaponPrepare()
  else
    self:_HideWeaponPrepare()
  end
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 839-847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_HideWeaponPrepare]
ItemDetailContentAdapter_truncated.HideWeaponPrepare = function(self)
  self._wtHarmItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtEffectiveRangeItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtRecoilControlItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtWaistItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtHandlingItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtStabilityItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtCheckBox:SetIsChecked(false, false)
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 849-881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_ShowWeaponPrepare]
ItemDetailContentAdapter_truncated.ShowWeaponPrepare = function(self)
  if not self._additionalInfo then
    logerror("ItemDetailContentAdapterDetail:SetWeaponInfo(): not self._additionalInfo ", debug.traceback())
    return
  end
  for index, value in pairs(self._additionalInfo) do
    if index == 0 then
    elseif index == 1 then
    elseif index == 2 then
      self._wtEffectiveRangeItem:SetSliderScope(0, 150)
      self._wtEffectiveRangeItem:SetSliderNum(value)
    elseif index == 3 then
      self._wtRecoilControlItem:SetSliderNum(value)
    elseif index == 4 then
      self._wtWaistItem:SetSliderNum(value)
    elseif index == 5 then
      self._wtHandlingItem:SetSliderNum(value)
    elseif index == 6 then
      self._wtStabilityItem:SetSliderNum(value)
    end
  end
  self._wtHarmItem:SetSliderVisible(ESlateVisibility.Visible)
  self._wtCheckBox:SetIsChecked(true, false)
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 883-896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:CalcWeaponHarm]
ItemDetailContentAdapter_truncated.CalcWeaponHarm = function(self, damageValue, armorDamageValue, curBulletId)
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

-- Original source @ItemDetailContentAdapterDetail.lua, lines 899-914.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:InitShortcuts]
ItemDetailContentAdapter_truncated.InitShortcuts = function(self, inActionName)
  if not IsHD() then
    return
  end
  if inActionName == nil or inActionName == "" then
    inActionName = "IrisSateHouse_OpenDetail_Gamepad"
  end
  if not self._OpenDetail then
    self._OpenDetail = self:AddInputActionBinding(inActionName, EInputEvent.IE_Pressed, self._OnDetailAttrButtonClicked, self, EDisplayInputActionPriority.UI_Stack)
    self._wtDetailAttr:SetDisplayInputAction(inActionName, true, nil, true)
  end
  self:_EnableWeaponDropDownGamepadFeature()
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 916-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:RemoveShortcuts]
ItemDetailContentAdapter_truncated.RemoveShortcuts = function(self)
  if not IsHD() then
    return
  end
  if self._OpenDetail then
    self:RemoveInputActionBinding(self._OpenDetail)
    self._OpenDetail = nil
  end
  self:_DisableWeaponDropDownGamepadFeature()
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 929-933.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_OnDetailAttrButtonClicked]
ItemDetailContentAdapter_truncated.OnDetailAttrButtonClicked = function(self)
  if IsHD() and self._wtDetailAttr then
    self._wtDetailAttr:ButtonClick()
  end
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 935-942.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_EnableWeaponDropDownGamepadFeature]
ItemDetailContentAdapter_truncated.EnableWeaponDropDownGamepadFeature = function(self)
  if self._wtWeaponDropDown then
    if not self._wtWeaponCheckButton then
      self._wtWeaponCheckButton = self._wtWeaponDropDown:Wnd("DFCommonCheckButton", UIWidgetBase)
    end
    self._wtWeaponCheckButton:Event("OnCheckButtonStateChanged", self._OnWeaponDropDownBoxOpenStateChanged, self)
  end
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 944-953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_DisableWeaponDropDownGamepadFeature]
ItemDetailContentAdapter_truncated.DisableWeaponDropDownGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtWeaponCheckButton then
    self._wtWeaponCheckButton:RemoveEvent("OnCheckButtonStateChanged")
  end
  self:_RemoveWeaponDropDownNavGroup()
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 956-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_OnWeaponDropDownBoxOpenStateChanged]
ItemDetailContentAdapter_truncated.OnWeaponDropDownBoxOpenStateChanged = function(self, eCheckButtonState)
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

-- Original source @ItemDetailContentAdapterDetail.lua, lines 970-985.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_RegisterWeaponDropDownNavGroup]
ItemDetailContentAdapter_truncated.RegisterWeaponDropDownNavGroup = function(self)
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

-- Original source @ItemDetailContentAdapterDetail.lua, lines 987-995.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_RemoveWeaponDropDownNavGroup]
ItemDetailContentAdapter_truncated.RemoveWeaponDropDownNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._wtWeaponDropDown then
    WidgetUtil.RemoveNavigationGroup(self._wtWeaponDropDown)
  end
  self._WeaponDropDownListNavGroup = nil
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 997-1001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_InitDropDownShortcuts]
ItemDetailContentAdapter_truncated.InitDropDownShortcuts = function(self)
  if not self._closeDropDownHandler then
    self._closeDropDownHandler = self:AddInputActionBinding("Back_Gamepad", EInputEvent.IE_Pressed, self._CloseDropDown, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 1003-1008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_RemoveDropDownShortcuts]
ItemDetailContentAdapter_truncated.RemoveDropDownShortcuts = function(self)
  if self._closeDropDownHandler then
    self:RemoveInputActionBinding(self._closeDropDownHandler)
    self._closeDropDownHandler = nil
  end
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 1010-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_CloseDropDown]
ItemDetailContentAdapter_truncated.CloseDropDown = function(self)
  self._wtWeaponDropDown:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 1016-1028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_InternalUpdateWeaponDropDownUI]
ItemDetailContentAdapter_truncated.InternalUpdateWeaponDropDownUI = function(self)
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

-- Original source @ItemDetailContentAdapterDetail.lua, lines 1030-1034.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:_InternalCanChangeFireType]
ItemDetailContentAdapter_truncated.InternalCanChangeFireType = function(self)
  local weaponID = GunsmithUIContextLogic.GetItemID()
  return ItemDetailLogic.CanChangeFireType(weaponID)
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 1036-1039.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:SetFireType]
ItemDetailContentAdapter_truncated.SetFireType = function(self, weaponDesc)
  local bSinglePumpFireMode = self:GetSinglePumpFireMode()
  ItemDetailLogic.SetFireType(weaponDesc, bSinglePumpFireMode)
end

-- Original source @ItemDetailContentAdapterDetail.lua, lines 1041-1043.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentAdapter<truncated>][string:GetSinglePumpFireMode]
ItemDetailContentAdapter_truncated.GetSinglePumpFireMode = function(self)
  return self._curWeaponFireTypeIndex ~= 0
end

return ItemDetailContentAdapter_truncated
