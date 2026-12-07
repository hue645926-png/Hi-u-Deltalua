-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem
-- Debug sources: @ItemDetailAdapterItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailAdapterItem = {}

-- Original source @ItemDetailAdapterItem.lua, lines 33-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:Ctor]
ItemDetailAdapterItem.Ctor = function(self)
  self._wtCanvas = self:Wnd("Canvas", UIWidgetBase)
  self._wtItemCanvas = self:Wnd("wItemSizeBox", UISizeBox)
  self._wtItemImage = self:Wnd("wItemIcon", UIImage)
  self._wtQualityBp = self:Wnd("wQualityBp", UIWidgetBase)
  self._wtSocketName = self:Wnd("wSocketName", UITextBlock)
  self._wtMask = self:Wnd("wtMask", UIImage)
  self._wtHightLight = self:Wnd("WVP_Common_DragSelectedBox", CommonItemHighlight)
  self._wtHightLight:Collapsed()
  self._wtSlotComp = self:Wnd("WBP_SlotCompSelected", UIImage)
  self._wtBindTypeIcon = self:Wnd("DFImage_109", UIImage)
  self._wtTimeImg = self:Wnd("DFImage_Time", UIImage)
  if isvalid(self._wtTimeImg) then
    self._wtTimeImg:Collapsed()
  end
  self._adapterItem = nil
  self._bCanFastUnequip = false
  self._bTipsShowBtton = false
  self.socketInfo = nil
  self.item = nil
  self.rootItem = nil
  self._bCanClick = true
  self._bItemCanFastEquip = false
  self._bOnPoorWeapon = false
  self._isOperateEquip = true
  self._dropIsMe = false
  self._isDrag = false
  if IsHD() then
    self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_ConsolesTips", self._OnShowTips, self._OnHideTips)
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 74-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_OnShowTips]
ItemDetailAdapterItem.OnShowTips = function(self, reason)
  self:_OnHideTips()
  if not WidgetUtil.IsGamepad() then
    return
  end
  if not self:_CanPickUpOrUnequip() then
    return
  end
  self._showDelayHandle = Timer.DelayCall(0, function()
    local function onTipLoaded(uiIns)
      self:_OnHideTips()
      
      local tipsData = {}
      if not Facade.GameFlowManager:CheckIsInFrontEnd() and self.rootItem and self.rootItem.InSlot and self.rootItem.InSlot:GetSlotGroup() ~= ESlotGroup.Player then
        table.insert(tipsData, {
          actionName = "ItemDetailPickupAdapter",
          tipsText = ItemDetailConfig.Loc.pickUp
        })
      end
      table.insert(tipsData, {
        actionName = "ItemDetailUnEquipAdapter",
        tipsText = ItemDetailConfig.Loc.unEquip
      })
      uiIns:SetTipsData(tipsData)
      local bIsValid = IsHD() and isvalid(self._wtTipsAnchor) and self._wtTipsAnchor.BindTipsWidget
      if bIsValid then
        self._wtTipsAnchor:BindTipsWidget(uiIns)
      end
    end
    
    self._TipHandle = Facade.UIManager:AsyncShowUI(UIName2ID.ItemDetailCommonKeyIconTips, onTipLoaded)
  end, self)
end

-- Original source @ItemDetailAdapterItem.lua, lines 106-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_OnHideTips]
ItemDetailAdapterItem.OnHideTips = function(self, reason)
  if self._showDelayHandle then
    Timer.CancelDelay(self._showDelayHandle)
    self._showDelayHandle = nil
  end
  local bIsValid = IsHD() and isvalid(self._wtTipsAnchor) and self._wtTipsAnchor.UnBindTipsWidget
  if bIsValid then
    self._wtTipsAnchor:UnBindTipsWidget()
  end
  if self._TipHandle then
    Facade.UIManager:CloseUIByHandle(self._TipHandle)
    self._TipHandle = nil
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 125-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_CanPickUpOrUnequip]
ItemDetailAdapterItem.CanPickUpOrUnequip = function(self)
  if not self._adapterItem or not self._bCanFastUnequip then
    return false
  end
  if not self.rootItem then
    return false
  end
  if not self.rootItem.InSlot then
    return false
  end
  return true
end

-- Original source @ItemDetailAdapterItem.lua, lines 138-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnOpen]
ItemDetailAdapterItem.OnOpen = function(self)
  if IsHD() then
    self:SetCppValue("DragMode", EViewDragMode.Normal)
    self:Event("OnFocusReceivedEvent", self._OnFocusReceived, self)
    self:Event("OnFocusLostEvent", self._OnFocusLost, self)
  else
    self:SetCppValue("DragMode", EViewDragMode.InverseValidateAngle)
    self:SetCppValue("DragAngle", 45)
  end
  self:SetBindTypeIcon(true)
  self._wtHightLight:Collapsed()
  self._wtSlotComp:Collapsed()
end

-- Original source @ItemDetailAdapterItem.lua, lines 154-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:Destroy]
ItemDetailAdapterItem.Destroy = function(self)
  if IsHD() then
    self:RemoveEvent("OnFocusReceivedEvent")
    self:RemoveEvent("OnFocusLostEvent")
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 161-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_OnFocusReceived]
ItemDetailAdapterItem.OnFocusReceived = function(self)
  if not IsHD() then
    return
  end
  self:_InitShortcut()
end

-- Original source @ItemDetailAdapterItem.lua, lines 169-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_OnFocusLost]
ItemDetailAdapterItem.OnFocusLost = function(self)
  if not IsHD() then
    return
  end
  self:_RemoveShortcut()
end

-- Original source @ItemDetailAdapterItem.lua, lines 178-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_InitShortcut]
ItemDetailAdapterItem.InitShortcut = function(self)
  if not IsHD() then
    return
  end
  if self:_CanPickUpOrUnequip() then
    if not Facade.GameFlowManager:CheckIsInFrontEnd() and self.rootItem and self.rootItem.InSlot and self.rootItem.InSlot:GetSlotGroup() ~= ESlotGroup.Player then
      self._BeginPickupShortcut = self:AddInputActionBinding("ItemDetailPickupAdapter", EInputEvent.IE_Pressed, self.OnDoubleClicked, self, EDisplayInputActionPriority.UI_Pop)
    end
    self._BeginOpenItemShortcut = self:AddInputActionBinding("ItemDetailUnEquipAdapter", EInputEvent.IE_Pressed, self.OnUnEquipBtnClicked, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 190-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_RemoveShortcut]
ItemDetailAdapterItem.RemoveShortcut = function(self)
  if not IsHD() then
    return
  end
  if self._BeginPickupShortcut then
    self:RemoveInputActionBinding(self._BeginPickupShortcut)
    self._BeginPickupShortcut = nil
  end
  if self._BeginOpenItemShortcut then
    self:RemoveInputActionBinding(self._BeginOpenItemShortcut)
    self._BeginOpenItemShortcut = nil
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 205-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnClose]
ItemDetailAdapterItem.OnClose = function(self)
  self:RemoveWeaponFinetune()
  self._parent = nil
end

-- Original source @ItemDetailAdapterItem.lua, lines 210-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnHide]
ItemDetailAdapterItem.OnHide = function(self)
  self:RemoveLuaEvent(Module.ItemDetail.Config.evtOnAdpaterItemClicked)
  self:RemoveLuaEvent(Module.ItemDetail.Config.evtItemDetailPanelClosed)
  self:RemoveLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop)
  self:RemoveLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled)
  self:RemoveLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart)
  self:_ClearAsyncLoadLogic()
  self:_OnHideTips()
end

-- Original source @ItemDetailAdapterItem.lua, lines 220-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnlyShowDataInit]
ItemDetailAdapterItem.OnlyShowDataInit = function(self, partSocket)
  self:Reset()
  if not partSocket then
    return
  end
  local IsShowPart = partSocket:IsShowPart()
  self:SetCppValue("bIsFocusable", IsShowPart)
  if IsShowPart then
    local aiid = partSocket:GetAttachItemId()
    local agid = partSocket:GetAttachGid()
    self._adapterItem = Module.ItemDetail.Field:GetCacheAdapterItem(aiid, agid)
    local Desc = WeaponAssemblyTool.ItemId_To_NewDesc(self._adapterItem.id)
    self._wtItemImage.Brush.ImageSize = FVector2D(64, 64)
    RuntimeIconTool.SetIconByDesc(Desc, self._wtItemImage)
    if Server.ArmedForceServer:GetCurArmedForceMode() ~= EArmedForceMode.MP then
      self._wtQualityBp:RefreshByItem(self._adapterItem)
      self._wtQualityBp:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtQualityBp:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.item = self._adapterItem
    local bInGame = not Facade.GameFlowManager:CheckIsInFrontEnd()
    self._bItemCanFastEquip = false
    self._wtMask:SetVisibility((self._bOnPoorWeapon or bInGame) and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
  else
    if self._bOnPoorWeapon then
      self._wtMask:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
    self._wtItemImage.Brush.ImageSize = FVector2D(140, 140)
    RuntimeIconTool.SetStaticIcon(partSocket:GetIconPath(), self._wtItemImage)
    self._wtQualityBp:SetVisibility(ESlateVisibility.Collapsed)
    self._wtMask:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:SetCppValue("BpIsEquip", IsShowPart)
  if IsShowPart then
    self:AddLuaEvent(Module.ItemDetail.Config.evtOnAdpaterItemClicked, self._evtOnAdpaterItemClicked, self)
    self:AddLuaEvent(Module.ItemDetail.Config.evtItemDetailPanelClosed, self._OnItemDetailPanelClosed, self)
  end
  self._wtSocketName:SetText(partSocket:GetSocketDisplayName() or "")
  if partSocket:GetSocketPartType() == ItemConfig.EAdapterItemType.Attacker then
    self:SetCppValue("BpStyle", 1)
  else
    self:SetCppValue("BpStyle", 0)
  end
  self:SetStyle()
  self._hasPropInfo = true
  self:SetBindTypeIcon(true)
  self:_UpdateTimeImg()
  self:_CacheHostMainPanelHandle()
end

-- Original source @ItemDetailAdapterItem.lua, lines 281-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnInitExtraData]
ItemDetailAdapterItem.OnInitExtraData = function(self, partSocket, gunItem, parent)
  self:Reset()
  if not partSocket then
    return
  end
  self._parent = parent
  self.socketInfo = partSocket
  self.rootItem = gunItem
  local IsShowPart = partSocket:IsShowPart()
  self:SetCppValue("bIsFocusable", IsShowPart)
  if IsShowPart then
    local aiid = partSocket:GetAttachItemId()
    local agid = partSocket:GetAttachGid()
    self._adapterItem = Module.ItemDetail.Field:GetCacheAdapterItem(aiid, agid)
    local rawPropInfo = gunItem:GetRawPropInfo()
    if agid ~= 0 and rawPropInfo then
      local childPropInfo = WeaponAssemblyTool.FindChildPropByGid(rawPropInfo, agid)
      if childPropInfo then
        self._adapterItem:SetRawPropInfo(childPropInfo)
        self._hasPropInfo = true
      end
    end
    local adapterFeature = self._adapterItem:GetAdapter()
    if adapterFeature then
      adapterFeature:InitFromCustom(partSocket:GetDurability())
      adapterFeature:SetAdapterData(gunItem, partSocket:GetSocketID())
      self._adapterItem:SetAdapterData(gunItem, partSocket:GetSocketID())
    end
    local Desc = WeaponAssemblyTool.ItemId_To_NewDesc(self._adapterItem.id)
    self._wtItemImage.Brush.ImageSize = FVector2D(64, 64)
    RuntimeIconTool.SetIconByDesc(Desc, self._wtItemImage)
    if Server.ArmedForceServer:GetCurArmedForceMode() ~= EArmedForceMode.MP then
      self._wtQualityBp:RefreshByItem(self._adapterItem)
      self._wtQualityBp:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtQualityBp:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.item = self._adapterItem
    self._adapterItem.rootItem = gunItem
    self._adapterItem.socketGUID = partSocket:GetSocketGUID()
    local bInGame = not Facade.GameFlowManager:CheckIsInFrontEnd()
    if adapterFeature then
      self._bItemCanFastEquip = adapterFeature.bCanFastEquip
      self._wtMask:SetVisibility(not (not self._bOnPoorWeapon and (not bInGame or adapterFeature.bCanFastEquip)) and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
    else
      self._bItemCanFastEquip = false
      self._wtMask:SetVisibility((self._bOnPoorWeapon or bInGame) and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
    end
  else
    if self._bOnPoorWeapon then
      self._wtMask:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
    self._wtItemImage.Brush.ImageSize = FVector2D(140, 140)
    RuntimeIconTool.SetStaticIcon(partSocket:GetIconPath(), self._wtItemImage)
    loginfo("ItemDetailAdapterItem:OnInitExtraData: partSocket:GetIconPath() :", partSocket:GetIconPath())
    self._wtQualityBp:SetVisibility(ESlateVisibility.Collapsed)
    self._wtMask:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:SetCppValue("BpIsEquip", IsShowPart)
  if IsShowPart then
    self:AddLuaEvent(Module.ItemDetail.Config.evtOnAdpaterItemClicked, self._evtOnAdpaterItemClicked, self)
    self:AddLuaEvent(Module.ItemDetail.Config.evtItemDetailPanelClosed, self._OnItemDetailPanelClosed, self)
  end
  self._wtSocketName:SetText(partSocket:GetSocketDisplayName() or "")
  if partSocket:GetSocketPartType() == ItemConfig.EAdapterItemType.Attacker then
    self:SetCppValue("BpStyle", 1)
  else
    self:SetCppValue("BpStyle", 0)
  end
  self:SetStyle()
  self:SetBindTypeIcon(true)
  self:_UpdateTimeImg()
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart, self._OnGlobalItemDragSelect, self)
  self:_CacheHostMainPanelHandle()
end

-- Original source @ItemDetailAdapterItem.lua, lines 377-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_OnItemDetailPanelClosed]
ItemDetailAdapterItem.OnItemDetailPanelClosed = function(self, item)
  if self._adapterItem == item then
    self._wtSlotComp:Collapsed()
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 394-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_evtOnAdpaterItemClicked]
ItemDetailAdapterItem.evtOnAdpaterItemClicked = function(self)
  self._wtSlotComp:Collapsed()
end

-- Original source @ItemDetailAdapterItem.lua, lines 398-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:Reset]
ItemDetailAdapterItem.Reset = function(self)
  self._wtHightLight:Collapsed()
  self._wtSlotComp:Collapsed()
  self._adapterItem = nil
  self._bCanFastUnequip = false
  self._bTipsShowBtton = false
  self.socketInfo = nil
  self.item = nil
  self.rootItem = nil
  self._bCanClick = true
  self._bItemCanFastEquip = false
  self._bOnPoorWeapon = false
  self._isOperateEquip = true
  self._dropIsMe = false
  self._hasPropInfo = false
  self:SetOnPoorWeapon(false)
  self:SetTitleVisible(true)
  self:_SetSizeType(0)
  self:SetWeaponFinetuneVisible(false)
end

-- Original source @ItemDetailAdapterItem.lua, lines 423-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:ReInit]
ItemDetailAdapterItem.ReInit = function(self, partSocket, gunItem, parent)
  self:OnInitExtraData(partSocket, gunItem, parent)
end

-- Original source @ItemDetailAdapterItem.lua, lines 427-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_CacheHostMainPanelHandle]
ItemDetailAdapterItem.CacheHostMainPanelHandle = function(self)
  self._cachedHostMainPanelHandle = Module.ItemDetail.Field:GetMainPanelHandle()
  self._cachedAdapterRaceHandle = Module.ItemDetail.Field:GetAdapterRaceHandle()
  self._cachedAdapterRacePushCount = Module.ItemDetail.Field:GetAdapterRacePushCount()
  self._cachedParent = self._parent
end

-- Original source @ItemDetailAdapterItem.lua, lines 435-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnClicked]
ItemDetailAdapterItem.OnClicked = function(self)
  if self._bCanClick == false then
    return
  end
  local _aid = tostring(self._adapterItem and self._adapterItem.id)
  if not isvalid(self) or hasdestroy(self) then
    logerror("[ADAPTER_RACE][ABORT-0] self destroyed, adapterId=", _aid)
    return
  end
  if self._cachedParent and (not isvalid(self._cachedParent) or hasdestroy(self._cachedParent)) then
    logerror("[ADAPTER_RACE][ABORT-1] cached parent destroyed, adapterId=", _aid)
    return
  end
  if self._cachedAdapterRaceHandle and hasdestroy(self._cachedAdapterRaceHandle) then
    logerror("[ADAPTER_RACE][ABORT-2] cached raceHandle destroyed, adapterId=", _aid)
    return
  end
  if self._cachedHostMainPanelHandle ~= nil then
    local curMainHandle = Module.ItemDetail.Field:GetMainPanelHandle()
    if curMainHandle ~= self._cachedHostMainPanelHandle then
      logerror("[ADAPTER_RACE][ABORT-3] mainHandle mismatch, cached=", tostring(self._cachedHostMainPanelHandle), " cur=", tostring(curMainHandle), " adapterId=", _aid)
      return
    end
  end
  local curRaceHandle = Module.ItemDetail.Field:GetAdapterRaceHandle()
  if self._cachedAdapterRaceHandle then
    if curRaceHandle ~= self._cachedAdapterRaceHandle then
      logerror("[ADAPTER_RACE][ABORT-4] raceHandle mismatch, cached=", tostring(self._cachedAdapterRaceHandle), " cur=", tostring(curRaceHandle), " adapterId=", _aid)
      return
    end
  elseif curRaceHandle == nil then
    local curPushCount = Module.ItemDetail.Field:GetAdapterRacePushCount()
    if curPushCount > (self._cachedAdapterRacePushCount or 0) then
      logerror("[ADAPTER_RACE][ABORT-6] race pushed-then-popped between cache and click, cachedPush=", tostring(self._cachedAdapterRacePushCount), " curPush=", tostring(curPushCount), " adapterId=", _aid)
      return
    end
  end
  if self._adapterItem ~= nil then
    Module.ItemDetail.Config.evtOnAdpaterItemClicked:Invoke()
    self._wtSlotComp:HitTestInvisible()
    Module.ItemDetail.Config.evtOnAdpaterItemClicked:Invoke()
    self._wtSlotComp:HitTestInvisible()
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHSelect)
    if self._bOnPoorWeapon then
      self._bTipsShowBtton = false
    end
    local btnTypeList = {}
    if not self._bOnPoorWeapon and self._bTipsShowBtton and (Facade.GameFlowManager:CheckIsInFrontEnd() or self._bItemCanFastEquip) then
      local function AddBtnTypeList(btnType)
        table.insert(btnTypeList, btnType)
      end
      
      local rootItemGroup = self.rootItem.InSlot and self.rootItem.InSlot:GetSlotGroup() or nil
      if rootItemGroup == Server.LootingServer:GetSelfSlotGroup() or rootItemGroup == ESlotGroup.SOLChallenge then
        if self._bCanFastUnequip then
          if IsConsole() then
            AddBtnTypeList(Module.ItemDetail.Config.ButtonTypeConsole.UnEquip)
          else
            AddBtnTypeList(Module.ItemDetail.Config.ButtonType.UnEquip)
          end
        end
      else
        if self._bCanFastUnequip then
          if IsConsole() then
            AddBtnTypeList(Module.ItemDetail.Config.ButtonTypeConsole.UnEquip)
          else
            AddBtnTypeList(Module.ItemDetail.Config.ButtonType.UnEquip)
          end
        end
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.PickUpAdapter)
      end
    end
    local parentPanel = Module.ItemDetail:GetItemDetailPanelUIInsByLevel(Module.ItemDetail.Config.ETipsLayerLevel.Main)
    local curLayerLevel = math.min(Module.ItemDetail.Field:GetPanelHandleNum() + 1, Module.ItemDetail.Config.ETipsLayerLevel.Second)
    local alignParent = self
    if parentPanel and (parentPanel.UINavID == UIName2ID.ItemDetailPanel or parentPanel.UINavID == UIName2ID.ItemDetailPanelInGame) and parentPanel.GetWidget and parentPanel.GetDetailItem then
      if ItemHelperTool.GetMainTypeById(parentPanel:GetDetailItem().id) == EItemType.Adapter then
        curLayerLevel = 1
      else
        alignParent = parentPanel:GetWidget()
      end
    end
    
    local function fOnDetailPanelLoaded(detailIns)
      if detailIns then
        detailIns:SetAdapterTipsShowButtonState(self._bTipsShowBtton)
        detailIns:SetAdapterFastUnequipState(self._bCanFastUnequip)
        detailIns:SetOnPoorWeaponState(self._bOnPoorWeapon)
      end
    end
    
    Module.ItemDetail:OpenItemDetailPanel(self._adapterItem, alignParent, false, self._bTipsShowBtton and 0 < #btnTypeList, btnTypeList, nil, fOnDetailPanelLoaded, curLayerLevel)
    logerror("[ADAPTER_RACE] OpenItemDetailPanel CALLED, adapterId=", tostring(self._adapterItem.id))
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 553-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnDoubleClicked]
ItemDetailAdapterItem.OnDoubleClicked = function(self)
  if not self:_CanPickUpOrUnequip() then
    return
  end
  self._wtSlotComp:Collapsed()
  local rootItemGroup = self.rootItem.InSlot:GetSlotGroup()
  if rootItemGroup ~= ESlotGroup.Player then
    ItemDetailLogic.OnPickUpAdapterItem(self._adapterItem)
  else
    if IsHD() and WidgetUtil.IsGamepad() and self._parent and self._adapterItem and self._parent.SetPendingUnEquipAdapter then
      local socketID
      if self.socketInfo then
        socketID = self.socketInfo:GetSocketID()
      end
      self._parent:SetPendingUnEquipAdapter(self._adapterItem.id, self._adapterItem.gid, socketID)
    end
    ItemDetailLogic.OnUnEquipBtnClicked(self._adapterItem)
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 596-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnUnEquipBtnClicked]
ItemDetailAdapterItem.OnUnEquipBtnClicked = function(self)
  if not self:_CanPickUpOrUnequip() then
    return nil
  end
  if IsHD() and WidgetUtil.IsGamepad() and self._parent and self._adapterItem and self._parent.SetPendingUnEquipAdapter then
    local socketID
    if self.socketInfo then
      socketID = self.socketInfo:GetSocketID()
    end
    self._parent:SetPendingUnEquipAdapter(self._adapterItem.id, self._adapterItem.gid, socketID)
  end
  ItemDetailLogic.OnUnEquipBtnClicked(self._adapterItem)
end

-- Original source @ItemDetailAdapterItem.lua, lines 613-644.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnDragDetected]
ItemDetailAdapterItem.OnDragDetected = function(self, inGeometry, inDragDropEvent, operation)
  loginfo("ItemDetailAdapterItem:OnDragDetected true")
  if self._parent and type(self._parent) == "table" then
    self._parent._isTearAdapter = true
  end
  if self._adapterItem == nil then
    return
  end
  if self._bOnPoorWeapon then
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.poorWeaponCantEquip)
    return
  end
  if not self._bCanFastUnequip then
    return
  end
  if not Facade.GameFlowManager:CheckIsInFrontEnd() and not self._bItemCanFastEquip then
    return
  end
  local previewItem, _ = Module.CommonWidget:GetOrCreateDragItemView()
  if not previewItem then
    return
  end
  local geometry = self:GetCachedGeometry()
  local viewSize = geometry:GetLocalSize()
  previewItem:SetItem(self._adapterItem)
  previewItem.socketInfo = self.socketInfo
  operation.WidgetReference = self
  operation.DefaultDragVisual = previewItem
  self._isOperateEquip = false
  self._dropIsMe = true
  self._isDrag = true
  LootingAudioLogic.PlayDragAudio(self._adapterItem.id)
end

-- Original source @ItemDetailAdapterItem.lua, lines 646-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnDrop]
ItemDetailAdapterItem.OnDrop = function(self, InGeometry, InDragDropEvent, operation)
  if not operation.DefaultDragVisual then
    return
  end
  local item = operation.DefaultDragVisual.item
  if not item then
    return
  end
  if self._dropIsMe then
    return
  end
  if self.rootItem and self.rootItem.InSlot and self.rootItem.InSlot:CheckVipContainerIsExpired() then
    return
  end
  if not self.socketInfo:CheckValidInstall(item.id) then
    return
  end
  if Module.FastEquip:CheckFastEquip(item, self.rootItem, true) then
    local adapterFeature = item:GetFeature(EFeatureType.Adapter)
    if adapterFeature and adapterFeature:IsAdapter() then
      if Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Settlement:GetInSettlementing() then
        if not item.InSlot then
          if not self.socketInfo:IsShowPart() or Module.FastEquip:CheckFastSwapPart(item, self.rootItem, self.socketInfo) then
            Module.FastEquip:FastSwapPart(item, self.rootItem, self.socketInfo)
          else
            local replacedPartName = ""
            local slotName = ""
            if self.item and self.item.name then
              replacedPartName = self.item.name
            end
            if operation.DefaultDragVisual and operation.DefaultDragVisual.socketInfo then
              slotName = operation.DefaultDragVisual.socketInfo:GetSocketDisplayName()
            end
            Module.CommonTips:ShowSimpleTip(string.format(Module.WeaponAssembly.Config.Loc.CantInstallPart_STip3, replacedPartName, slotName))
            return
          end
        else
          Module.FastEquip:FastEquip(item, self.rootItem, self.socketInfo)
        end
      else
        Module.FastEquip:FastEquip(item, self.rootItem, self.socketInfo)
      end
      LootingAudioLogic.PlayEquipAudio(item.id)
    end
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 705-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnDragEnter]
ItemDetailAdapterItem.OnDragEnter = function(self, inGeometry, inDragDropEvent, operation)
  if not self._parent then
    return
  end
  if not operation or not operation.DefaultDragVisual then
    return
  end
  local item = operation.DefaultDragVisual.item
  if not self._dropIsMe then
    local bCanInstall = self.socketInfo:CheckValidInstall(item.id) and Module.FastEquip:CheckFastEquip(item, self.rootItem, false)
    if not bCanInstall then
      self._wtHightLight:PlayDoubleDoubleInvalid()
    elseif self.socketInfo:IsShowPart() and not item.InSlot and not Module.FastEquip:CheckFastSwapPart(item, self.rootItem, self.socketInfo) then
      self._wtHightLight:PlayDoubleDoubleInvalid()
    else
      self._wtHightLight:PlayDoubleValidAnim()
    end
    self._wtHightLight:Visible()
    return
  end
  if not self._parent._isTearAdapter then
    return
  end
  loginfo("ItemDetailAdapterItem:OnDragEnter false")
  Module.ItemDetail.Config.evtWeaponNoPrepareEquip:Invoke()
  Module.CommonWidget:PostNotifyDragEnter(self, inGeometry, inDragDropEvent, operation)
end

-- Original source @ItemDetailAdapterItem.lua, lines 739-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:OnDragLeave]
ItemDetailAdapterItem.OnDragLeave = function(self, inGeometry, inDragDropEvent, operation)
  self._wtHightLight:Collapsed()
  if not self._parent or not self._parent._isTearAdapter then
    return
  end
  if not self._dropIsMe then
    return
  end
  local adpaterItemIds = {}
  local weaponFeature = self.rootItem:GetFeature(EFeatureType.Weapon)
  weaponFeature:ForEachPropInfo(function(propInfo)
    if propInfo.id ~= self.socketInfo:GetAttachItemId() then
      table.insert(adpaterItemIds, propInfo.id)
    end
  end)
  local gunItem = WeaponAssemblyTool.GetPresetPreviewGunFromRecId(weaponFeature:GetPresetWeaponId())
  gunItem = gunItem or WeaponAssemblyTool.CreatePreviewPresetGun(weaponFeature:GetPresetWeaponId())
  if not gunItem then
    loginfo("Can't get gunItem, plz check")
    return
  end
  local tmpDesc = gunItem:GetModularDesc()
  local additionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(tmpDesc)
  Module.ItemDetail.Config.evtWeaponPrepareEquip:Invoke(additionalInfo)
  loginfo("ItemDetailAdapterItem:OnDragLeave false")
  Module.CommonWidget:PostNotifyDragLeave(self, inDragDropEvent, operation)
end

-- Original source @ItemDetailAdapterItem.lua, lines 770-775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_OnGlobalItemDragCancelled]
ItemDetailAdapterItem.OnGlobalItemDragCancelled = function(self)
  self._wtHightLight:Collapsed()
  self._isOperateEquip = true
  self._dropIsMe = false
  self._isDrag = false
end

-- Original source @ItemDetailAdapterItem.lua, lines 777-825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_OnGlobalItemDragSelect]
ItemDetailAdapterItem.OnGlobalItemDragSelect = function(self, itemInfo)
  local itemFeature = itemInfo.item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if not self.socketInfo then
    return
  end
  if (self.socketInfo:GetSocketPartType() ~= itemInfo.item.itemSubType or featureType ~= EFeatureType.Adapter) and not self.socketInfo:CheckValidInstall(itemInfo.item.id) then
    return
  end
  local suitableSocketIDs = WeaponAssemblyTool.GetWeaponSuitableSocketsForAdapter(self.rootItem:GetRawDescObj(), itemInfo.item.id)
  if not table.contains(suitableSocketIDs, self.socketInfo:GetSocketID()) then
    return
  end
  if self.socketInfo:IsShowPart() and not itemInfo.item.InSlot and not Module.FastEquip:CheckFastSwapPart(itemInfo.item, self.rootItem, self.socketInfo) then
    return
  end
  if self._isOperateEquip then
    self._wtHightLight:Visible()
    local expiredFlag = false
    if self.rootItem and self.rootItem.InSlot and self.rootItem.InSlot:CheckVipContainerIsExpired() then
      expiredFlag = true
    end
    if Module.FastEquip:CheckFastEquip(itemInfo.item, self.rootItem, false) and not expiredFlag then
      if self.socketInfo:IsShowPart() then
        self._wtHightLight:PlayDropReplaceValidAnim()
      else
        self._wtHightLight:PlayDropValidAnim()
      end
    elseif self.socketInfo:IsShowPart() then
      self._wtHightLight:PlayDropReplaceInvalidAnim()
    else
      self._wtHightLight:PlayDropInvalidAnim()
    end
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 827-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_UpdateTimeImg]
ItemDetailAdapterItem.UpdateTimeImg = function(self)
  if not isvalid(self._wtTimeImg) then
    return
  end
  local bShow = self._adapterItem and ItemDetailLogic.IsExpiration(self._adapterItem)
  if bShow then
    self._wtTimeImg:SelfHitTestInvisible()
  else
    self._wtTimeImg:Collapsed()
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 839-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:SetBindTypeIcon]
ItemDetailAdapterItem.SetBindTypeIcon = function(self, visible)
  self._wtBindTypeIcon:Collapsed()
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
    return
  end
  if visible and self.item then
    local bindType = PropBindingType.BindingNotBind
    if self._hasPropInfo then
      local propInfo = self.item:GetRawPropInfo()
      local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
      if not ItemOperaTool.CheckRunWarehouseLogic() and propInfo and iscppvalid(playerState) then
        bindType = UInventoryUtil.GetBindType(playerState, propInfo.bind_player, propInfo.bRawBinded)
      else
        bindType = self.item.bindType
      end
    elseif not self._hasPropInfo and self.rootItem and self.rootItem.bindType then
      bindType = self.rootItem.bindType
      self.item:ForceSetBindType(bindType)
    end
    if bindType == PropBindingType.BindingBinded then
      self._wtBindTypeIcon:AsyncSetImagePath(Module.ItemDetail.Config.BindingIcon, false)
      self._wtBindTypeIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White(50%)"))
      self._wtBindTypeIcon:HitTestInvisible()
    elseif bindType >= PropBindingType.BindingTeammate then
      self._wtBindTypeIcon:AsyncSetImagePath(Module.ItemDetail.Config.TeamBindingIcon, false)
      self._wtBindTypeIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Highlight01"))
      self._wtBindTypeIcon:HitTestInvisible()
    end
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 872-886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:SetDragState]
ItemDetailAdapterItem.SetDragState = function(self, bCanDrag)
  bCanDrag = bCanDrag and self._adapterItem ~= nil and (Facade.GameFlowManager:CheckIsInFrontEnd() or self._bItemCanFastEquip)
  bCanDrag = bCanDrag and not Facade.GameFlowManager:IsInOBMode()
  if bCanDrag then
    self:SetCppValue("bHandleDrag", true)
    self:SetCppValue("bPreciseClick", false)
  else
    self:SetCppValue("bHandleDrag", false)
    if IsHD() then
      self:SetCppValue("bPreciseClick", false)
    else
      self:SetCppValue("bPreciseClick", true)
    end
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 888-890.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:SetTipsShowButtonState]
ItemDetailAdapterItem.SetTipsShowButtonState = function(self, bTipsShowBtton)
  self._bTipsShowBtton = bTipsShowBtton
end

-- Original source @ItemDetailAdapterItem.lua, lines 892-894.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:SetFastUnequipState]
ItemDetailAdapterItem.SetFastUnequipState = function(self, bCanFastUnequip)
  self._bCanFastUnequip = bCanFastUnequip
end

-- Original source @ItemDetailAdapterItem.lua, lines 896-898.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:SetCanClick]
ItemDetailAdapterItem.SetCanClick = function(self, bCanClick)
  self._bCanClick = bCanClick
end

-- Original source @ItemDetailAdapterItem.lua, lines 900-908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:SetOnPoorWeapon]
ItemDetailAdapterItem.SetOnPoorWeapon = function(self, bOnPoorWeapon)
  self._bOnPoorWeapon = bOnPoorWeapon
  if bOnPoorWeapon then
    self._bCanFastUnequip = false
    self._bTipsShowBtton = false
    self._wtMask:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self:SetCppValue("LuaDragDropOp", nil)
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 910-912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_SetSizeType]
ItemDetailAdapterItem.SetSizeType = function(self, sizeType)
  self:SetCppValue("BpSize", sizeType)
end

-- Original source @ItemDetailAdapterItem.lua, lines 914-917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:SetSizeSmall]
ItemDetailAdapterItem.SetSizeSmall = function(self)
  self:_SetSizeType(1)
  self:SetStyle()
end

-- Original source @ItemDetailAdapterItem.lua, lines 919-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:SetTitleVisible]
ItemDetailAdapterItem.SetTitleVisible = function(self, bVisible)
  self._wtSocketName:SetVisibility(bVisible and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
end

-- Original source @ItemDetailAdapterItem.lua, lines 923-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:GetRootItem]
ItemDetailAdapterItem.GetRootItem = function(self)
  return self.rootItem
end

-- Original source @ItemDetailAdapterItem.lua, lines 927-930.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:RemoveWeaponFinetune]
ItemDetailAdapterItem.RemoveWeaponFinetune = function(self)
  local uiID = UIName2ID.IVPreciseComponent
  Facade.UIManager:RemoveSubUI(self, uiID, self._wtWeaponFinetuneInsId)
end

-- Original source @ItemDetailAdapterItem.lua, lines 932-957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:SetWeaponFinetuneVisible]
ItemDetailAdapterItem.SetWeaponFinetuneVisible = function(self, bVisible)
  local function fCallback()
    local bIsValid = isvalid(self._wtWeaponFinetune)
    
    if not bIsValid then
      return
    end
    if bVisible then
      self._wtWeaponFinetune:SelfHitTestInvisible()
    else
      self._wtWeaponFinetune:Collapsed()
    end
  end

  local bIsValid = isvalid(self._wtWeaponFinetune)
  if bIsValid then
    fCallback()
    return
  end
  if not bVisible then
    return
  end
  self:_InternalCreateWeaponFinetuneWidget(fCallback)
end

-- Original source @ItemDetailAdapterItem.lua, lines 959-999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_InternalCreateWeaponFinetuneWidget]
ItemDetailAdapterItem.InternalCreateWeaponFinetuneWidget = function(self, fCallback)
  local uiID = UIName2ID.IVPreciseComponent

  local function fLoadFinCallback()
    local weakIns, instanceId = Facade.UIManager:AddSubUI(self, uiID, self._wtCanvas)
    self._wtWeaponFinetuneInsId = instanceId
    local component = getfromweak(weakIns)
    local bIsValid = isvalid(component)
    if not bIsValid then
      logerror("ItemDetailAdapterItem -- UIName2ID.IVPreciseComponent Create failed!!!")
      return
    end
    self._wtWeaponFinetune = component
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(component)
    if not canvasSlot then
      logerror("ItemDetailAdapterItem -- UIName2ID.IVPreciseComponent canvasSlot is nil!!!")
      component:Collapsed()
      return
    end
    local bottomLeftAnchor = FAnchors()
    bottomLeftAnchor.Minimum = LuaGlobalConst.BOTTOM_LEFT_VECTOR
    bottomLeftAnchor.Maximum = LuaGlobalConst.BOTTOM_LEFT_VECTOR
    canvasSlot:SetAutoSize(true)
    canvasSlot:SetAnchors(bottomLeftAnchor)
    canvasSlot:SetPosition(FVector2D(0, 0))
    canvasSlot:SetAlignment(FVector2D(0, 1))
    if fCallback then
      fCallback()
    end
  end

  if Facade.UIManager:CheckUIHasBeenLoaded(uiID) then
    fLoadFinCallback()
  else
    self._asyncCreateUIBatchId = Facade.UIManager:AsyncLoadUIResOnly(uiID, fLoadFinCallback, nil)
  end
end

-- Original source @ItemDetailAdapterItem.lua, lines 1001-1011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItem][string:_ClearAsyncLoadLogic]
ItemDetailAdapterItem.ClearAsyncLoadLogic = function(self)
  if self._asyncCreateUIBatchId and Facade.ResourceManager:CancelLoadByBatchId(self._asyncCreateUIBatchId) then
    local batch = Facade.ResourceManager:GetBatchByBatchId(self._asyncCreateUIBatchId)
    if batch and batch.mapPath2Idx then
      for path, _ in pairs(batch.mapPath2Idx) do
        loginfo("ItemDetailAdapterItem:_ClearAsyncLoadLogic---------子UI中断加载,已取消:", path)
      end
    end
  end
  self._asyncCreateUIBatchId = nil
end

return ItemDetailAdapterItem
