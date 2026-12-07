-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix
-- Debug sources: @keyManagerPanelFix.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyManagerPanelFix = {}

-- Original source @keyManagerPanelFix.lua, lines 15-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:Ctor]
KeyManagerPanelFix.Ctor = function(self)
  self._wtCommonCheckInstruction = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  self._wtManagerBtn = self:Wnd("wtManagerBtn", DFCommonButtonOnly)
  self._wtExpandBtn = self:Wnd("wtExpandBtn", DFCommonButtonOnly)
  self._wtExChangeBtn = self:Wnd("wtExChangeBtn", DFCommonButtonOnly)
  if self._wtManagerBtn and self._wtManagerBtn.SetPreciseTap then
    self._wtManagerBtn:SetPreciseTap()
  end
  self:_BindEvents()
  self._bShowGridPanel = false
  self.hoverHandle = nil
  self._wtDFTipsAnchor = nil
  self._refreshTimer = nil
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnShowDescriptionTip, self._OnHideDescriptionTip)
end

-- Original source @keyManagerPanelFix.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:OnOpen]
KeyManagerPanelFix.OnOpen = function(self)
end

-- Original source @keyManagerPanelFix.lua, lines 46-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:OnClose]
KeyManagerPanelFix.OnClose = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle)
    self.hoverHandle = nil
  end
  Facade.UIManager:ClearAllSubUI(self)
  self:_ReleaseRefreshTimer()
end

-- Original source @keyManagerPanelFix.lua, lines 57-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:OnShow]
KeyManagerPanelFix.OnShow = function(self)
  self:AddLuaEvent(InventoryConfig.Events.evtEnterSellMode, self._ExpiredPanelRefresh, self)
  self:AddLuaEvent(InventoryConfig.Events.evtKeyContainerExpandBtnClicked, self._OnKeyContainerExpandBtnClicked, self)
  self:_SetupRefreshTimer()
end

-- Original source @keyManagerPanelFix.lua, lines 66-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:OnHide]
KeyManagerPanelFix.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:_ReleaseRefreshTimer()
end

-- Original source @keyManagerPanelFix.lua, lines 82-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_BindEvents]
KeyManagerPanelFix.BindEvents = function(self)
  if self._wtManagerBtn then
    self._wtManagerBtn:Event("OnClicked", self._OnManagerBtnClicked, self)
  end
  if self._wtExpandBtn then
    self._wtExpandBtn:Event("OnClicked", self._OnExpandBtnClicked, self)
  end
  if self._wtExChangeBtn then
    self._wtExChangeBtn:Event("OnClicked", self._OnExchangeBtnClicked, self)
  end
end

-- Original source @keyManagerPanelFix.lua, lines 106-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_OnCheckStateChanged]
KeyManagerPanelFix.OnCheckStateChanged = function(self, bChecked)
  if bChecked then
    self:_OnShowDescriptionTip()
  else
    self:_OnHideDescriptionTip()
  end
end

-- Original source @keyManagerPanelFix.lua, lines 115-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_OnManagerBtnClicked]
KeyManagerPanelFix.OnManagerBtnClicked = function(self)
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local equipItem = keyChainSlot and keyChainSlot:GetEquipItem()
  local equipmentFeature = equipItem and equipItem:GetFeature()
  local bCanUse = equipmentFeature and equipmentFeature:PermissionCanUse() or false
  if bCanUse then
    Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseKeyChainManager, nil, nil)
  else
    ItemOperaTool.TransferSlotItems(ESlotType.KeyChainContainer)
  end
end

-- Original source @keyManagerPanelFix.lua, lines 134-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_OnExpandBtnClicked]
KeyManagerPanelFix.OnExpandBtnClicked = function(self)
  local currentExpandedState = Facade.ConfigManager:GetBoolean("KeyContainerView_GridPanelExpanded", true)
  local newExpandedState = not currentExpandedState
  self:_RefrshExpandState(newExpandedState)
  InventoryConfig.Events.evtKeyContainerExpandChanged:Invoke(newExpandedState)
end

-- Original source @keyManagerPanelFix.lua, lines 150-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_OnExchangeBtnClicked]
KeyManagerPanelFix.OnExchangeBtnClicked = function(self)
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local keyChain = keyChainSlot and keyChainSlot:GetEquipItem()
  if not keyChain then
    loginfo("[KeyManagerPanelFix]: _OnExchangeBtnClicked keyChain is nil")
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.SafeBoxAndKeyChainPopWindow, nil, nil, keyChainSlot.SlotType, keyChain)
end

-- Original source @keyManagerPanelFix.lua, lines 167-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_OnShowDescriptionTip]
KeyManagerPanelFix.OnShowDescriptionTip = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle)
    self.hoverHandle = nil
  end
  self.hoverHandle = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = Module.Inventory.Config.Loc.HoverSafeSpaceDes
      }
    }
  }, self._wtDFTipsAnchor)
end

-- Original source @keyManagerPanelFix.lua, lines 180-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_OnHideDescriptionTip]
KeyManagerPanelFix.OnHideDescriptionTip = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @keyManagerPanelFix.lua, lines 188-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_SetPanelType]
KeyManagerPanelFix.SetPanelType = function(self)
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local equipItem = keyChainSlot and keyChainSlot:GetEquipItem()
  local equipmentFeature = equipItem and equipItem:GetFeature()
  local bExpire = equipmentFeature and not equipmentFeature:PermissionCanUse()
  if bExpire == nil then
    bExpire = true
    logerror("KeyManagerPanelFix:_SetPanelType()  --  bExpire == nil")
  end
  self:SetType(bExpire)
  if self._wtManagerBtn then
    if bExpire then
      self._wtManagerBtn:SetMainTitle(InventoryConfig.Loc.TransferAll)
    else
      self._wtManagerBtn:SetMainTitle(InventoryConfig.Loc.KeyChainManage)
    end
  end
end

-- Original source @keyManagerPanelFix.lua, lines 211-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_SetExpandBtnType]
KeyManagerPanelFix.SetExpandBtnType = function(self)
  local bExpanded = Facade.ConfigManager:GetBoolean("KeyContainerView_GridPanelExpanded", true)
  self:_RefrshExpandState(bExpanded)
end

-- Original source @keyManagerPanelFix.lua, lines 218-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_RefrshExpandState]
KeyManagerPanelFix.RefrshExpandState = function(self, bExpand)
  local imagePath = ""
  if bExpand then
    self._bShowGridPanel = true
    imagePath = "PaperSprite'/Game/UI/UIAtlas/System/Warehouse/BakedSprite/Warehouse_Icon_01.Warehouse_Icon_01'"
  else
    self._bShowGridPanel = false
    imagePath = "PaperSprite'/Game/UI/UIAtlas/System/Warehouse/BakedSprite/Warehouse_Icon_02.Warehouse_Icon_02'"
  end
  local SoftPath = FSoftObjectPath()
  SoftPath:SetPath(imagePath)
  if self._wtExpandBtn then
    self._wtExpandBtn:SetImageSoftPath(SoftPath, SoftPath)
  end
end

-- Original source @keyManagerPanelFix.lua, lines 237-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_InternalRefresh]
KeyManagerPanelFix.InternalRefresh = function(self)
  self:_SetPanelType()
  self:_SetExpandBtnType()
end

-- Original source @keyManagerPanelFix.lua, lines 244-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_SetupRefreshTimer]
KeyManagerPanelFix.SetupRefreshTimer = function(self)
  self:_ReleaseRefreshTimer()
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local equipItem = keyChainSlot and keyChainSlot:GetEquipItem()
  local equipmentFeature = equipItem and equipItem:GetFeature()
  if not equipmentFeature then
    self:_InternalRefresh()
    return
  end
  local bCanUse = equipmentFeature:PermissionCanUse()
  if not bCanUse then
    self:_InternalRefresh()
    return
  end
  local expireTimes = equipmentFeature._expireTimes
  if not expireTimes or expireTimes <= 0 then
    self:_InternalRefresh()
    return
  end
  local currentTime = os.time()
  local remainingTime = expireTimes - currentTime
  if remainingTime <= 3600 then
    self._refreshTimer = Timer:NewIns(1, 0)
    self._refreshTimer:AddListener(self._InternalRefresh, self)
    self._refreshTimer:Start()
    loginfo("[KeyManagerPanelFix]: 创建定时器，剩余时间", remainingTime, "秒")
  else
    self:_InternalRefresh()
    loginfo("[KeyManagerPanelFix]: 剩余时间大于1小时，直接刷新，剩余时间", remainingTime, "秒")
  end
end

-- Original source @keyManagerPanelFix.lua, lines 293-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_ReleaseRefreshTimer]
KeyManagerPanelFix.ReleaseRefreshTimer = function(self)
  if self._refreshTimer then
    self._refreshTimer:Release()
    self._refreshTimer = nil
    loginfo("[KeyManagerPanelFix]: 释放刷新定时器")
  end
end

-- Original source @keyManagerPanelFix.lua, lines 302-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_OnKeyContainerExpandBtnClicked]
KeyManagerPanelFix.OnKeyContainerExpandBtnClicked = function(self, bExpand)
  self:RefreshView()
end

-- Original source @keyManagerPanelFix.lua, lines 308-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:_ExpiredPanelRefresh]
KeyManagerPanelFix.ExpiredPanelRefresh = function(self, bEnterSell)
  if not self:IsVisible() then
    return
  end
  if bEnterSell then
    self:HitTestInvisible()
  else
    self:Visible()
  end
end

-- Original source @keyManagerPanelFix.lua, lines 329-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:SetGridPanelExpand]
KeyManagerPanelFix.SetGridPanelExpand = function(self, bExpand)
  self:_OnExpandBtnClicked(bExpand)
end

-- Original source @keyManagerPanelFix.lua, lines 334-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:RefreshView]
KeyManagerPanelFix.RefreshView = function(self)
  self:_InternalRefresh()
end

-- Original source @keyManagerPanelFix.lua, lines 339-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:IsGridPanelShowing]
KeyManagerPanelFix.IsGridPanelShowing = function(self)
  return self._bShowGridPanel
end

-- Original source @keyManagerPanelFix.lua, lines 344-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyManagerPanelFix][string:ForceRefreshTimer]
KeyManagerPanelFix.ForceRefreshTimer = function(self)
  self:_SetupRefreshTimer()
end

return KeyManagerPanelFix
