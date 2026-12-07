-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBluePrintWeapon
-- Debug sources: @ItemDetailContentBluePrintWeapon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentBluePrintWeapon = {}

-- Original source @ItemDetailContentBluePrintWeapon.lua, lines 19-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBluePrintWeapon][string:Ctor]
ItemDetailContentBluePrintWeapon.Ctor = function(self)
  self._itemInfo = nil
  self._wtWeaponAdaptsContent = self:Wnd("wWeaponAdaptsContent", UIWidgetBase)
  self._wtWeaponAdaptsWrapBox = self:Wnd("wWeaponAdaptsWrapBox", UIWidgetBase)
  self._wtBluePrintEffectLabel = self:Wnd("wHeadsetLabelBtn", UIWidgetBase)
  self._wtBluePrintEffectTextWrap = self:Wnd("wBuffWrapVerticalBox", UIWidgetBase)
  self._wtCollectionItemDescPanel1 = self:Wnd("WBP_Collections_ItemDetail_1", UIWidgetBase)
  self._wtCollectionItemDesc1 = self:Wnd("WBP_Collections_ItemDetail_1", UIWidgetBase):Wnd("wDescriptionText", UIWidgetBase)
  self._wtCollectionItemDesc2 = self:Wnd("WBP_Collections_ItemDetail_2", UIWidgetBase):Wnd("wDescriptionText", UIWidgetBase)
  self._wtCollectionItemDesc3 = self:Wnd("WBP_Collections_ItemDetail_3", UIWidgetBase):Wnd("wDescriptionText", UIWidgetBase)
  self._allAdapterWeakUI = {}
  self._partSocketdataContainer = RecycleContainer:NewIns(GunsmithWeaponSocketBaseData)
end

-- Original source @ItemDetailContentBluePrintWeapon.lua, lines 36-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBluePrintWeapon][string:Destroy]
ItemDetailContentBluePrintWeapon.Destroy = function(self)
  releaseobject(self._partSocketdataContainer)
  self._partSocketdataContainer = nil
  self._weaponAttribute = nil
end

-- Original source @ItemDetailContentBluePrintWeapon.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBluePrintWeapon][string:_Reset]
ItemDetailContentBluePrintWeapon.Reset = function(self)
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  self._partSocketdataContainer:Reset()
end

-- Original source @ItemDetailContentBluePrintWeapon.lua, lines 48-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBluePrintWeapon][string:SetItem]
ItemDetailContentBluePrintWeapon.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_Reset()
  self:_SetCollectionWeaponDetail()
end

-- Original source @ItemDetailContentBluePrintWeapon.lua, lines 54-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBluePrintWeapon][string:_SetCollectionWeaponDetail]
ItemDetailContentBluePrintWeapon.SetCollectionWeaponDetail = function(self)
  self:_SetItemAdapter()
  self:_SetBluePrintEffect()
  self:_SetCollectionWeaponText()
end

-- Original source @ItemDetailContentBluePrintWeapon.lua, lines 67-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBluePrintWeapon][string:_SetItemAdapter]
ItemDetailContentBluePrintWeapon.SetItemAdapter = function(self)
  local itemDetailField = Module.ItemDetail.Field
  local weaponDescription = WeaponHelperTool.GetWeaponDescriptionFromSkinID(self._itemInfo.id)
  local allNodeTree = UAssembleWeaponDataLibrary.GetAssemblePartNodesFromeDesc(weaponDescription)
  local allWeaponPartNodes = allNodeTree.AllNodes
  local socketArray = {}
  local rootNodeSocketList, attackAdapterSocket
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBox)
  self._allAdapterWeakUI = {}
  for key, node in pairs(allWeaponPartNodes) do
    if node.NodeType == EModularPartNodeType.Adpater and node.AllSocketList:Num() > 0 then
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
        if luaSocket:CanBeInteraction() then
          table.insert(socketArray, luaSocket)
        end
      end
    end
  end
  if #socketArray == 0 then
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
    
    table.sort(socketArray, sortFunc)
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    local bInMpMode = armedForceMode == EArmedForceMode.MP
    local showNum = #socketArray
    local curAdapterIdx = 0
    for idx, socket in ipairs(socketArray) do
      if socket:GetSocketPartType() == ItemConfig.EAdapterItemType.Attacker then
        attackAdapterSocket = socket
        showNum = showNum - 1
      else
        curAdapterIdx = curAdapterIdx + 1
        
        local function OnGetSubUIFinished(itemIns)
          itemIns:SetVisibility(ESlateVisibility.Visible)
          itemIns:SetFastUnequipState(false)
          itemIns:SetOnPoorWeapon(bShowPoorWeaponInfo)
        end
        
        local function OnCreateSubUIFinished(itemIns)
          OnGetSubUIFinished(itemIns)
          self:_AfterLoadSubUI()
        end
        
        local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailAdapterItem, self._wtWeaponAdaptsWrapBox, nil, socket, self._itemInfo, self)
        if weakUIIns then
          do
            local uiIns = getfromweak(weakUIIns)
            if uiIns then
              table.insert(self._allAdapterWeakUI, weakUIIns)
              OnCreateSubUIFinished(uiIns)
            end
          end
        end
      end
    end
  end
end

-- Original source @ItemDetailContentBluePrintWeapon.lua, lines 190-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBluePrintWeapon][string:_SetBluePrintEffect]
ItemDetailContentBluePrintWeapon.SetBluePrintEffect = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBluePrintEffectTextWrap)
  local weaponSkinData = WeaponHelperTool.GetWeaponSkinDataTable()
  self._wtBluePrintEffectLabel:SetVisibility(ESlateVisibility.Collapsed)
  if weaponSkinData and weaponSkinData[self._itemInfo.id] and weaponSkinData[self._itemInfo.id].EffectsDes then
    local skinEffect = weaponSkinData[self._itemInfo.id].EffectsDes
    if 0 < #skinEffect then
      self._wtBluePrintEffectLabel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      for _, effectDes in pairs(skinEffect) do
        Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailDesc, self._wtBluePrintEffectTextWrap, nil, effectDes, true)
      end
    end
  end
end

-- Original source @ItemDetailContentBluePrintWeapon.lua, lines 206-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBluePrintWeapon][string:_SetCollectionWeaponText]
ItemDetailContentBluePrintWeapon.SetCollectionWeaponText = function(self)
  local skinsInfo = Facade.TableManager:GetTable("WeaponSkin/WeaponSkinDataTable")
  local skinInfo = skinsInfo[self._itemInfo.id]
  if not skinInfo then
    loginfo("please check WeaponSkinDataTable:", self._itemInfo.id)
    return
  end
  local weaponName = ItemConfigTool.GetItemName(skinInfo.BaseWeaponId)
  local gainNum = 0
  local rowDesc = skinInfo.RowDescription
  self._wtCollectionItemDescPanel1:Collapsed()
  self._wtCollectionItemDesc1:SetText(string.format(Module.ItemDetail.Config.Loc.collectionItemDesc1, weaponName))
  local descString = StringUtil.PluralTextFormat(Module.ItemDetail.Config.Loc.collectionItemDesc2, {GainNum = gainNum, WeaponName = weaponName})
  self._wtCollectionItemDesc2:SetText(descString)
  self._wtCollectionItemDesc3:SetText(string.format(Module.ItemDetail.Config.Loc.collectionItemDesc3, weaponName))
end

-- Original source @ItemDetailContentBluePrintWeapon.lua, lines 223-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBluePrintWeapon][string:OnClose]
ItemDetailContentBluePrintWeapon.OnClose = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBox)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBluePrintEffectTextWrap)
end

return ItemDetailContentBluePrintWeapon
