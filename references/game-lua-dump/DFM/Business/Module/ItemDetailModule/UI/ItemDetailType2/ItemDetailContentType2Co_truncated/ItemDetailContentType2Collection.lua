-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>
-- Debug sources: @ItemDetailContentType2Collection.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentType2Co_truncated = {}

-- Original source @ItemDetailContentType2Collection.lua, lines 19-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>][string:Ctor]
ItemDetailContentType2Co_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._onClickedCallback = nil
  self._wtWeaponAdaptsContent = self:Wnd("wWeaponAdaptsContent", UIWidgetBase)
  self._wtWeaponAdaptsWrapBox = self:Wnd("wWeaponAdaptsWrapBox", UIWidgetBase)
  self._wtBluePrintEffectLabel = self:Wnd("wHeadsetLabelBtn", UIWidgetBase)
  self._wtBluePrintEffectTextWrap = self:Wnd("wBuffWrapVerticalBox", UIWidgetBase)
  self._wtCollectionItemDescBox = self:Wnd("wBuffWrapVerticalBox_1", UIWidgetBase)
  self._wtCollectionItemDescPanel1 = self:Wnd("WBP_Collections_ItemDetail_1", UIWidgetBase)
  self._wtCollectionItemDesc1 = self:Wnd("WBP_Collections_ItemDetail_1", UIWidgetBase):Wnd("wDescriptionText", UIWidgetBase)
  self._wtCollectionItemDesc2 = self:Wnd("WBP_Collections_ItemDetail_2", UIWidgetBase):Wnd("wDescriptionText", UIWidgetBase)
  self._wtCollectionItemDesc3 = self:Wnd("WBP_Collections_ItemDetail_3", UIWidgetBase):Wnd("wDescriptionText", UIWidgetBase)
  self._wtDesc = self:Wnd("wDesc", UITextBlock)
  self._wtClickButton = self:Wnd("WBP_CommonButtonV3S1", DFButtonOnly)
  if self._wtClickButton then
    self._wtClickButton:Event("OnClicked", self._ButtonOnClicked, self)
  end
  self._allAdapterWeakUI = {}
  self._partSocketdataContainer = RecycleContainer:NewIns(GunsmithWeaponSocketBaseData)
end

-- Original source @ItemDetailContentType2Collection.lua, lines 45-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>][string:Destroy]
ItemDetailContentType2Co_truncated.Destroy = function(self)
  releaseobject(self._partSocketdataContainer)
  self._partSocketdataContainer = nil
end

-- Original source @ItemDetailContentType2Collection.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>][string:_Reset]
ItemDetailContentType2Co_truncated.Reset = function(self)
  self._partSocketdataContainer:Reset()
end

-- Original source @ItemDetailContentType2Collection.lua, lines 55-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>][string:SetItem]
ItemDetailContentType2Co_truncated.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self._bSimpleDetail = exArgs.bSimple
  self._onClickedCallback = exArgs.btnCallback
  self:_Reset()
  self:_SetCollectionWeaponDetail()
end

-- Original source @ItemDetailContentType2Collection.lua, lines 64-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>][string:_SetCollectionWeaponDetail]
ItemDetailContentType2Co_truncated.SetCollectionWeaponDetail = function(self)
  self:_SetBluePrintEffect()
  self._wtDesc:SetText(self._itemInfo.description)
  if self._bSimpleDetail then
    self._wtClickButton:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.Collapsed)
    self._wtCollectionItemDescBox:SetVisibility(ESlateVisibility.Collapsed)
  else
    self:_SetItemAdapter()
    self:_SetCollectionWeaponText()
  end
end

-- Original source @ItemDetailContentType2Collection.lua, lines 84-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>][string:_SetItemAdapter]
ItemDetailContentType2Co_truncated.SetItemAdapter = function(self)
  local itemDetailField = Module.ItemDetail.Field
  local weaponDescription = WeaponHelperTool.GetWeaponDescriptionFromSkinID(self._itemInfo.id)
  local allNodeTree = UAssembleWeaponDataLibrary.GetAssemblePartNodesFromeDesc(weaponDescription)
  local allWeaponPartNodes = allNodeTree.AllNodes
  local socketArray = {}
  local rootNodeSocketList, attackAdapterSocket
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
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBox)
  self._allAdapterWeakUI = {}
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
          itemIns:SetDragState(true)
          itemIns:SetSizeSmall()
          itemIns:SetTitleVisible(false)
          itemIns:SetFastUnequipState(false)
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

-- Original source @ItemDetailContentType2Collection.lua, lines 211-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>][string:_SetBluePrintEffect]
ItemDetailContentType2Co_truncated.SetBluePrintEffect = function(self)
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

-- Original source @ItemDetailContentType2Collection.lua, lines 227-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>][string:_SetCollectionWeaponText]
ItemDetailContentType2Co_truncated.SetCollectionWeaponText = function(self)
  local skinsInfo = Facade.TableManager:GetTable("WeaponSkin/WeaponSkinDataTable")
  local skinInfo = skinsInfo[self._itemInfo.id]
  local weaponName = ItemConfigTool.GetItemName(skinInfo.BaseWeaponId)
  local gainNum = 0
  local rowDesc = skinInfo.RowDescription
  self._wtCollectionItemDesc1:SetText(string.format(Module.ItemDetail.Config.Loc.collectionItemDesc1, weaponName))
  self._wtCollectionItemDescPanel1:Collapsed()
  local descString = StringUtil.PluralTextFormat(Module.ItemDetail.Config.Loc.collectionItemDesc2, {GainNum = gainNum, WeaponName = weaponName})
  self._wtCollectionItemDesc2:SetText(descString)
  self._wtCollectionItemDesc3:SetText(string.format(Module.ItemDetail.Config.Loc.collectionItemDesc3, weaponName))
  self._wtCollectionItemDescBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ItemDetailContentType2Collection.lua, lines 242-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>][string:_ButtonOnClicked]
ItemDetailContentType2Co_truncated.ButtonOnClicked = function(self)
  if self._onClickedCallback then
    safecall(self._onClickedCallback)
  end
end

-- Original source @ItemDetailContentType2Collection.lua, lines 251-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Co<truncated>][string:OnClose]
ItemDetailContentType2Co_truncated.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBluePrintEffectTextWrap)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBox)
end

return ItemDetailContentType2Co_truncated
