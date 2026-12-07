-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView
-- Debug sources: @AssemblyQuickOperationMainView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyQuickOperationMainView = {}

-- Original source @AssemblyQuickOperationMainView.lua, lines 22-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:Ctor]
AssemblyQuickOperationMainView.Ctor = function(self)
  self._bCanOperate = false
  self._fOnConfirm = nil
  self._limitGroupInstanceId = nil
  self._wtSOLChallengeDFSizeBox = self:Wnd("DFSizeBox_59", UIWidgetBase)
  self._wtSOLChallengeRoot = self:Wnd("DFNamedSlot_SOLChallenge", UIWidgetBase)
  self._wtBtnConfirm = self:Wnd("WBP_CommonButtonV1S1", DFCommonButtonOnly)
  self._wtBtnConfirm:Event("OnClicked", self._OnBtnConfirmClicked, self)
  self._wtBtnConfirm:Event("OnDeClicked", self._OnBtnConfirmClicked, self)
  self._wtExchangeBtn = self:Wnd("WBP_DFCommonButtonV1S2", DFCommonButtonOnly)
  self._wtExchangeBtn:Event("OnClicked", self._OnExchangeClicked, self)
  self:_CanceProcessing()
  self._wtAssemblyDrag = self:Wnd("WBP_AssemblyDrag", UIWidgetBase)
  self:_InitContainerSlotViews()
  self._wtMedicineScrollBox = UIUtil.WndWaterfallScrollBox(self, "wtWaterFallList", self._OnGetItemCount, self._OnProcessItemWidget)
  if DFHD_LUA == 1 then
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultSecondary)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 47-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnOpen]
AssemblyQuickOperationMainView.OnOpen = function(self)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 50-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnClose]
AssemblyQuickOperationMainView.OnClose = function(self)
  self._limitGroupInstanceId = nil
  Facade.UIManager:ClearSubUIByParent(self, self._wtSOLChallengeRoot)
  Server.InventoryServer:ClearSlotGroup(ESlotGroup.Preset)
  Module.ArmedForce.Field:CleanWarehouseIVPoolByType(Module.ArmedForce.Config.EAssemblyWarehouseIVPoolType.QuickOperation)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnDeactivate]
AssemblyQuickOperationMainView.OnDeactivate = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtSOLChallengeRoot)
  Server.InventoryServer:ClearSlotGroup(ESlotGroup.Preset)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 67-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnShowBegin]
AssemblyQuickOperationMainView.OnShowBegin = function(self)
  Module.CommonBar:BindBackHandler(self.CloseMainPanel, self)
  self:_ResetContainerSlotViewsContainerSlot()
  self:_AddListeners()
  ArmedForceField:SetShowQuickOperationTipsed(false)
  LogAnalysisTool.SetPresetModuleUseValueByStr("TakeMedicine", 1)
  Module.Inventory:RegisterCommonClickBehavior()
  Module.ArmedForce:ClearQuickOperationDataInfo()
  Module.ArmedForce:GenQuickOperationDataInfo(self._myCurSubViewType)
  self:_InitView()
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayType", EHallMainDisplayType.EquipMedicine)
  Module.ArmedForce.Config.evtArmedForceQuickOperationOpen:Invoke(self._myCurSubViewType)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnShow]
AssemblyQuickOperationMainView.OnShow = function(self)
  Server.ShopServer:SetLimitClicker(true)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnHide]
AssemblyQuickOperationMainView.OnHide = function(self)
  Server.ShopServer:SetLimitClicker(false)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 91-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnHideBegin]
AssemblyQuickOperationMainView.OnHideBegin = function(self)
  self:RemoveAllLuaEvent()
  self:ReleaseTimer()
  self:_SetAllSlotViewOnHide()
  Module.Inventory:UnregisterCommonClickBehavior()
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 100-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnInitExtraData]
AssemblyQuickOperationMainView.OnInitExtraData = function(self, subViewType, fOnConfirm)
  self:_CanceProcessing()
  self._bCanOperate = false
  self._myCurSubViewType = subViewType
  self._fOnConfirm = fOnConfirm
  self._bShowBtn = false
  if self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SOLAssemblyQuickOperationBullet)
    Module.CommonBar:RegStackUITopBarTitle(self, Module.ArmedForce.Config.Loc.ConfigureBulletTitle)
  elseif self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Medicine then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SOLAssemblyQuickOperationMedicine)
    Module.CommonBar:RegStackUITopBarTitle(self, Module.ArmedForce.Config.Loc.ConfigureMedicineTitle)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 128-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_InitContainerSlotViews]
AssemblyQuickOperationMainView.InitContainerSlotViews = function(self)
  local function fPostItemRefresh1(itemView)
    self:PostItemRefresh2(itemView)
  end

  local function fPostEquipItemRefresh(itemView)
    if itemView.item then
      itemView:SetCustomInteractivity(true)
      itemView:EnableComponent(EComp.BottomLeftIconText, false)
      itemView:EnableComponent(EComp.BottomRightIconText, false)
      itemView:EnableComponent(EComp.TopRightIconText, false)
      self:SetTipsLogic(itemView, false, false)
      itemView:SetCppValue("bPreciseClick", true)
      local maskComponent = itemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVGreyMask, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
      if maskComponent then
        itemView:EnableComponent(EComp.GreyMask, true)
      end
    end
  end

  logerror("【AssemblyQuickOperationMainView】管理warehouse对象池 InitContainerSlotViews")

  local function fObtainCustomWarehouseIVFromPool()
    return Module.ArmedForce.Field:ObtainWarehouseIV(Module.ArmedForce.Config.EAssemblyWarehouseIVPoolType.QuickOperation)
  end

  local function fFreeWarehouseIVToPool(warehouseIV)
    Module.ArmedForce.Field:FreeWarehouseIV(Module.ArmedForce.Config.EAssemblyWarehouseIVPoolType.QuickOperation, warehouseIV)
  end

  self._wtAssemblyBackpack = self:Wnd("WBP_AssemblyBackpack", UIWidgetBase)
  self._wtMainScrollBox = self._wtAssemblyBackpack:Wnd("wtMainScrollBox", UIScrollBox)
  self._wtCHContainerView = self._wtAssemblyBackpack:Wnd("wtCHContainerView", WarehouseContainerPanel)
  self._wtCHContainerView:InitContainerSlot(ESlotType.ChestHangingContainer, ESlotGroup.Preset)
  self._wtCHContainerView:GetEquipSlotView():BindPostRefreshFunc(fPostEquipItemRefresh)
  self._wtChestHangingCapacity = self._wtCHContainerView:GetCapacityText()
  self._wtChestHangingSlotView = self._wtCHContainerView:GetContainerSlotView()
  self._wtChestHangingSlotView:BindItemViewPostRefreshFunc(fPostItemRefresh1)
  self._wtChestHangingSlotView:SetCustomWarehouseIVFromPool(true, fObtainCustomWarehouseIVFromPool, fFreeWarehouseIVToPool)
  self._wtPocketContainerView = self._wtAssemblyBackpack:Wnd("wtPocketContainerView", WarehouseContainerPanel)
  self._wtPocketContainerView:InitContainerSlot(ESlotType.Pocket, ESlotGroup.Preset)
  self._wtPocketCapacity = self._wtPocketContainerView:GetCapacityText()
  self._wtPocketSlotView = self._wtPocketContainerView:GetContainerSlotView()
  self._wtPocketSlotView:BindItemViewPostRefreshFunc(fPostItemRefresh1)
  self._wtPocketSlotView:SetCustomWarehouseIVFromPool(true, fObtainCustomWarehouseIVFromPool, fFreeWarehouseIVToPool)
  self._wtBagContainerView = self._wtAssemblyBackpack:Wnd("wtBagContainerView", WarehouseContainerPanel)
  self._wtBagContainerView:InitContainerSlot(ESlotType.BagContainer, ESlotGroup.Preset)
  self._wtBagContainerView:GetEquipSlotView():BindPostRefreshFunc(fPostEquipItemRefresh)
  self._wtBagCapacity = self._wtBagContainerView:GetCapacityText()
  self._wtBagSlotView = self._wtBagContainerView:GetContainerSlotView()
  self._wtBagSlotView:BindItemViewPostRefreshFunc(fPostItemRefresh1)
  self._wtBagSlotView:SetCustomWarehouseIVFromPool(true, fObtainCustomWarehouseIVFromPool, fFreeWarehouseIVToPool)
  self._wtSafeBoxContainerView = self._wtAssemblyBackpack:Wnd("wtSafeBoxContainerView", WarehouseContainerPanel)
  self._wtSafeBoxContainerView:InitContainerSlot(ESlotType.SafeBoxContainer, ESlotGroup.Preset)
  self._wtSafeBoxContainerView:GetEquipSlotView():BindPostRefreshFunc(fPostEquipItemRefresh)
  self._wtSafeBoxCapacity = self._wtSafeBoxContainerView:GetCapacityText()
  self._wtSafeBoxSlotView = self._wtSafeBoxContainerView:GetContainerSlotView()
  self._wtSafeBoxSlotView:SetSlotMaxPreviewSize(5, 0)
  self._wtSafeBoxSlotView:BindItemViewPostRefreshFunc(fPostItemRefresh1)
  self._wtSafeBoxSlotView:SetCustomWarehouseIVFromPool(true, fObtainCustomWarehouseIVFromPool, fFreeWarehouseIVToPool)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 200-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_ResetContainerSlotViewsContainerSlot]
AssemblyQuickOperationMainView.ResetContainerSlotViewsContainerSlot = function(self)
  self._wtCHContainerView:InitContainerSlot(ESlotType.ChestHangingContainer, ESlotGroup.Preset)
  self._wtPocketContainerView:InitContainerSlot(ESlotType.Pocket, ESlotGroup.Preset)
  self._wtBagContainerView:InitContainerSlot(ESlotType.BagContainer, ESlotGroup.Preset)
  self._wtSafeBoxContainerView:InitContainerSlot(ESlotType.SafeBoxContainer, ESlotGroup.Preset)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 208-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_AddListeners]
AssemblyQuickOperationMainView.AddListeners = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtLocalMoveResult, self._OnLocalMoveResult, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtRemoveWeaponBullet, self._OnRemoveBulletForWeapon, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtFinishQuickOperationData, self._OnFinishQuickOperationData, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnOperationItemAddClicked, self._OnOperationItemAddClicked, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnOperationItemViewDecreaseClicked, self._OnOperationItemViewDecreaseClicked, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnOperationItemViewUpDatePropInfo, self._OnOnOperationItemViewUpDatePropInfo, self)
  self:AddLuaEvent(Server.AuctionServer.Events.evtOnCSAuctionGetSaleListBatchRes, self._RefreshConfirmBtn, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnDragLeaveAssemblyBackpack, self._OnDragLeaveAssemblyBackpack, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragStart, self._OnGlobalItemDragStart, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDrop, self._OnGlobalItemDrop, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtItemDoubleClicked, self._OnItemDoubleClicked, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtQuickOperationDataInfoChanged, self._OnQuickOperationDataInfoChanged, self)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 229-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_InitView]
AssemblyQuickOperationMainView.InitView = function(self)
  self._wtBtnConfirm:Collapsed()
  self._wtExchangeBtn:Collapsed()
  self:InitContainerItems()
  self:_RefreshContainerItems()
  self._wtMedicineScrollBox:RefreshAllItems()
  self:_RefreshCapacity()
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 242-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_SetAllSlotViewOnHide]
AssemblyQuickOperationMainView.SetAllSlotViewOnHide = function(self)
  local function fSetItemViewOnHide(slotType)
    local slotView = self:_GetSlotView(slotType)
    
    if slotView then
      local allItemView = slotView:GetAllItemViews()
      for index, itemView in pairs(allItemView) do
        if itemView.OnHide then
          itemView:OnHide()
        end
      end
    end
  end

  fSetItemViewOnHide(ESlotType.ChestHangingContainer)
  fSetItemViewOnHide(ESlotType.Pocket)
  fSetItemViewOnHide(ESlotType.BagContainer)
  fSetItemViewOnHide(ESlotType.SafeBoxContainer)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 261-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_GetSlotView]
AssemblyQuickOperationMainView.GetSlotView = function(self, slotType)
  local slotView
  if slotType == ESlotType.BagContainer then
    slotView = self._wtBagSlotView
  elseif slotType == ESlotType.ChestHangingContainer then
    slotView = self._wtChestHangingSlotView
  elseif slotType == ESlotType.Pocket then
    slotView = self._wtPocketSlotView
  elseif slotType == ESlotType.SafeBoxContainer then
    slotView = self._wtSafeBoxSlotView
  end
  return slotView
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 277-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_GetContainerView]
AssemblyQuickOperationMainView.GetContainerView = function(self, slotType)
  local containerView
  if slotType == ESlotType.BagContainer then
    containerView = self._wtBagContainerView
  elseif slotType == ESlotType.ChestHangingContainer then
    containerView = self._wtCHContainerView
  elseif slotType == ESlotType.Pocket then
    containerView = self._wtPocketContainerView
  elseif slotType == ESlotType.SafeBoxContainer then
    containerView = self._wtSafeBoxContainerView
  end
  return containerView
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 293-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:SetTipsLogic]
AssemblyQuickOperationMainView.SetTipsLogic = function(self, itemView, bHandleClick, bHandleDrag)
  local function fOnClickCallback()
    CommonWidgetConfig.Events.evtItemClicked:Invoke(itemView, false)
  end

  itemView:SetCppValue("bHandleClick", bHandleClick)
  if bHandleClick then
    itemView:BindCustomOnClicked(fOnClickCallback)
  end
  itemView:SetCppValue("bHandleClickR", false)
  itemView:SetCppValue("bHandleHover", false)
  itemView:SetHandleDrag(bHandleDrag)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 307-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:PostItemRefresh2]
AssemblyQuickOperationMainView.PostItemRefresh2 = function(self, itemView)
  if itemView.item then
    itemView:SetCustomInteractivity(true)
    local healthFeature = itemView.item:GetFeature(EFeatureType.Health)
    local bulletFeature = itemView.item:GetFeature(EFeatureType.Bullet)
    if healthFeature and self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Medicine then
      self:SetTipsLogic(itemView, true, true)
      itemView:EnableComponent(EComp.GreyMask, false)
      if itemView.item.bNeedBuy then
        local component = itemView:FindOrAdd(EComp.NeedBuyIcon, UIName2ID.IVShoppingCartComponent, EIVSlotPos.MaskLayer, EIVCompOrder.MaskLayerOrder)
        itemView:EnableComponent(EComp.NeedBuyIcon, true)
      else
        itemView:EnableComponent(EComp.NeedBuyIcon, false)
      end
    elseif bulletFeature and self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
      self:SetTipsLogic(itemView, true, true)
      itemView:EnableComponent(EComp.GreyMask, false)
      if itemView.item.bNeedBuy then
        local component = itemView:FindOrAdd(EComp.NeedBuyIcon, UIName2ID.IVShoppingCartComponent, EIVSlotPos.MaskLayer, EIVCompOrder.MaskLayerOrder)
        itemView:EnableComponent(EComp.NeedBuyIcon, true)
      else
        itemView:EnableComponent(EComp.NeedBuyIcon, false)
      end
    else
      itemView:EnableComponent(EComp.NeedBuyIcon, false)
      self:SetTipsLogic(itemView, true, true)
      local maskComponent = itemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVGreyMask, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
      if maskComponent then
        itemView:EnableComponent(EComp.GreyMask, true)
      end
    end
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 354-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_GetExchangeItemDataList]
AssemblyQuickOperationMainView.GetExchangeItemDataList = function(self)
  local itemDataList = {}
  local itemIdList = {}
  local allQuickOperationDataInfo = Module.ArmedForce.Field:GetAllQuickOperationDataInfo()
  for id, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
    local buyNum = quickOperationDataInfo:GetBuyNum()
    local allBuyNum = 0
    if quickOperationDataInfo.itemMainType == EItemType.Bullet then
      local weaponBulletBuyNum = quickOperationDataInfo:GetWeaponBulletBuyNum()
      allBuyNum = buyNum + weaponBulletBuyNum
    elseif quickOperationDataInfo.itemMainType == EItemType.Medicine then
      allBuyNum = buyNum
    end
    if 0 < allBuyNum then
      local itemData = {
        id = id,
        num = allBuyNum,
        targetSlotType = ESlotType.None
      }
      table.insert(itemDataList, itemData)
      table.insert(itemIdList, id)
    end
  end
  return itemDataList, itemIdList
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 380-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnExchangeClicked]
AssemblyQuickOperationMainView.OnExchangeClicked = function(self)
  local itemDataList, itemIdList = self:_GetExchangeItemDataList()
  if not table.isempty(itemIdList) then
    local bHasExchangeChannel = Module.Shop:CheckBatchExchangeChannel(itemIdList)
    if bHasExchangeChannel then
      local function fCallback(bIsFullySucceed)
        local redistributionIds = {}
        
        for _, itemData in ipairs(itemDataList) do
          redistributionIds[itemData.id] = true
        end
        logwarning("配装配置物资兑换结束", bIsFullySucceed)
        QuickOperationLogic.RedistributionQuickOperationData(redistributionIds)
        self:RefreshAllQuickOperationDataNeedBuyItemView()
        self:_RefreshAllBtn()
      end
      
      Module.Shop:ShowShopPopWindow(itemDataList, fCallback)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.NoExchangeChannel)
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.NoExchangeChannel)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 404-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnBtnConfirmClicked]
AssemblyQuickOperationMainView.OnBtnConfirmClicked = function(self)
  if self._bProcessing then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ClickTooSoonPleaseWait)
    return
  end
  if self._fOnConfirm then
    self:ReleaseTimer()
    self._bProcessing = true
    self._wtBtnConfirm:SetIsEnabledStyle(false)
    self._processingTimerHandle = Timer.DelayCall(15, function()
      if self._bProcessing then
        logerror("AssemblyQuickOperationMainView:OnBtnProcessClicked 耗时15秒还未处理完配子弹或者配药")
        self._bProcessing = false
        self._wtBtnConfirm:SetIsEnabledStyle(true)
      end
    end, self)
    local bBuyLimited = false
    local curPriceValues = QuickOperationLogic.GetQuickOperationDataCost()
    local currencyStringTable = {}
    if curPriceValues and next(curPriceValues) then
      for currencyType, currencyValue in pairs(curPriceValues) do
        local currencyNum = Server.InventoryServer:GetPlayerCurrencyNum(currencyType)
        if 0 < currencyValue and currencyValue > currencyNum then
          bBuyLimited = true
        end
      end
      if bBuyLimited then
        self:_CanceProcessing()
        Module.CommonTips:ShowSimpleTip(ServerTipCode.MaintainanceFail)
        return
      else
        self._fOnConfirm()
      end
    else
      self._fOnConfirm()
    end
    Module.ArmedForce.Config.evtProcessBtnClicked:Invoke()
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 447-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:ReleaseTimer]
AssemblyQuickOperationMainView.ReleaseTimer = function(self)
  if self._processingTimerHandle then
    Timer.CancelDelay(self._processingTimerHandle)
    self._processingTimerHandle = nil
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 454-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshCapacity]
AssemblyQuickOperationMainView.RefreshCapacity = function(self, inSlotType)
  local function fRefreshCapacity(slotType)
    local containerView = self:_GetContainerView(slotType)
    
    if containerView then
      containerView:RefreshCapacity()
    end
  end

  if inSlotType then
    fRefreshCapacity(inSlotType)
  else
    fRefreshCapacity(ESlotType.ChestHangingContainer)
    fRefreshCapacity(ESlotType.Pocket)
    fRefreshCapacity(ESlotType.BagContainer)
    fRefreshCapacity(ESlotType.SafeBoxContainer)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 477-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshExchangeBtn]
AssemblyQuickOperationMainView.RefreshExchangeBtn = function(self)
  local itemDataList, itemIdList = self:_GetExchangeItemDataList()
  if not table.isempty(itemIdList) then
    local bHasExchangeChannel = Module.Shop:CheckBatchExchangeChannel(itemIdList)
    self:_CheckExchangeChannelCallback(bHasExchangeChannel)
  else
    self._wtExchangeBtn:Collapsed()
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 487-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnQuickOperationDataInfoChanged]
AssemblyQuickOperationMainView.OnQuickOperationDataInfoChanged = function(self, id)
  self:_RefreshLimitGroupInfo(id)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 491-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshLimitGroupInfo]
AssemblyQuickOperationMainView.RefreshLimitGroupInfo = function(self, id)
  local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(id)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() and quickOperationDataInfo then
    local btnConfirmVisibility = self._wtBtnConfirm:GetVisibility()
    if btnConfirmVisibility ~= ESlateVisibility.Collapsed then
      local arenaShopLimitType = quickOperationDataInfo:GetArenaShopLimitType()
      if 0 < arenaShopLimitType then
        local limitGroupData = Module.ArmedForce.Field:GetlimitGroupDataByType(arenaShopLimitType)
        if limitGroupData then
          if limitGroupData.buyNum and 0 < limitGroupData.buyNum then
            self._curLimitGrouData = {
              type = arenaShopLimitType,
              usedLimitNum = limitGroupData.usedLimitNum,
              totalLimitNum = limitGroupData.totalLimitNum
            }
            self:_ShowLimitGroupInfo(self._curLimitGrouData)
            return
          end
        else
          logerror("AssemblyQuickOperationMainView _RefreshLimitGroupInfo limitGroupData is nil", id, arenaShopLimitType)
        end
      elseif self._curLimitGrouData then
        self:_ShowLimitGroupInfo(self._curLimitGrouData)
        return
      end
    end
  end
  self._curLimitGrouData = nil
  self._wtSOLChallengeDFSizeBox:Collapsed()
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 527-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_ShowLimitGroupInfo]
AssemblyQuickOperationMainView.ShowLimitGroupInfo = function(self, limitGrouData)
  self._wtSOLChallengeDFSizeBox:SelfHitTestInvisible()
  local weakUIIns, instanceId
  if self._limitGroupInstanceId then
    weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SOLChallengeSelectItems, self._wtSOLChallengeRoot, self._limitGroupInstanceId)
  else
    weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SOLChallengeSelectItems, self._wtSOLChallengeRoot)
    self._limitGroupInstanceId = instanceId
  end
  if isvalid(weakUIIns) then
    local wtlimitGroupInfo = getfromweak(weakUIIns)
    if wtlimitGroupInfo and limitGrouData then
      wtlimitGroupInfo:RefreshData(limitGrouData)
    end
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 548-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_CheckExchangeChannelCallback]
AssemblyQuickOperationMainView.CheckExchangeChannelCallback = function(self, bCanExchange)
  if bCanExchange then
    self._wtExchangeBtn:SelfHitTestInvisible()
  else
    self._wtExchangeBtn:Collapsed()
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 557-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshConfirmBtn]
AssemblyQuickOperationMainView.RefreshConfirmBtn = function(self)
  if self._bShowBtn then
    self._wtBtnConfirm:SelfHitTestInvisible()
    local curPriceValues = QuickOperationLogic.GetQuickOperationDataCost()
    local textContent = ""
    local bBuyLimited = false
    if curPriceValues and next(curPriceValues) then
      for currencyType, currencyValue in pairs(curPriceValues) do
        local currencyNum = Server.InventoryServer:GetPlayerCurrencyNum(currencyType)
        if 0 < currencyValue then
          if currencyValue > currencyNum then
            bBuyLimited = true
          end
          if textContent ~= "" then
            textContent = textContent .. ","
          end
          local priceIconText = ECurrencyClientType2RichIconTxtV2[currencyType]
          local priceValueText = CurrencyHelperTool.GetCurrencyNumFormatStr(currencyValue, CurrencyHelperTool.EKMThousandsType.None)
          local priceText = ""
          if bBuyLimited then
            priceText = priceIconText .. string.format(Module.ArmedForce.Config.Loc.RedColorText, priceValueText)
          else
            priceText = priceIconText .. priceValueText
          end
          if textContent then
            textContent = textContent .. priceText
          else
            textContent = priceText
          end
        end
      end
    else
      textContent = Module.ArmedForce.Config.Loc.Confirm
    end
    self._wtBtnConfirm:SetMainTitle(textContent)
  else
    self._wtBtnConfirm:Collapsed()
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 598-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshAllBtn]
AssemblyQuickOperationMainView.RefreshAllBtn = function(self)
  self:_RefreshExchangeBtn()
  self:_RefreshConfirmBtn()
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 603-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnLocalMoveResult]
AssemblyQuickOperationMainView.OnLocalMoveResult = function(self, moveCmd)
  self._bShowBtn = true
  self:_ReDistribute(moveCmd)
  self:_RefreshCapacity()
  self:_RefreshAllBtn()
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 611-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_ReDistribute]
AssemblyQuickOperationMainView.ReDistribute = function(self, moveCmd)
  local itemId = moveCmd.item.id
  if #moveCmd.targetItems == 1 then
    local targetItem = moveCmd.targetItems[1]
    if moveCmd.item.bindType == targetItem.bindType and moveCmd.item.id == targetItem.id then
      local moveItemGid = moveCmd.item.gid
      local targetItemGid = targetItem.gid
      local quickOperationDataInfo = ArmedForceField:GetQuickOperationDataInfo(itemId)
      if quickOperationDataInfo then
        local quickOperationItemData_move = quickOperationDataInfo:GetItemDataByGid(moveItemGid)
        local quickOperationItemData_target = quickOperationDataInfo:GetItemDataByGid(targetItemGid)
        if quickOperationItemData_move and quickOperationItemData_target then
          local tatalBuyNum = quickOperationItemData_move.buyNum + quickOperationItemData_target.buyNum
          local tatalMoveNum = quickOperationItemData_move.moveNum + quickOperationItemData_target.moveNum
          assert(tatalBuyNum + tatalMoveNum == moveCmd.item.num + targetItem.num, string.format("本地挪动移动、购买总数量不一致，==> [quickOperationItemData_1 buyNum = %s, moveNum = %s], [quickOperationItemData_2 buyNum = %s, moveNum = %s], [moveCmd.item.num = %s, targetItem.num = %s]", quickOperationItemData_move.buyNum, quickOperationItemData_move.moveNum, quickOperationItemData_target.buyNum, quickOperationItemData_target.moveNum, moveCmd.item.num, targetItem.num))
          if tatalBuyNum < moveCmd.item.num then
            local moveNum = moveCmd.item.num - tatalBuyNum
            quickOperationDataInfo:SetItemData(moveCmd.item, moveNum, tatalBuyNum)
            quickOperationDataInfo:SetItemData(targetItem, targetItem.num, 0)
          else
            quickOperationDataInfo:SetItemData(moveCmd.item, 0, moveCmd.item.num)
            local buyNum = tatalBuyNum - moveCmd.item.num
            local moveNum = targetItem.num - buyNum
            quickOperationDataInfo:SetItemData(targetItem, moveNum, buyNum)
          end
          self:_RefreshNeedBuyItemView(itemId)
        else
          logerror(string.format("AssemblyQuickOperationMainView:_ReDistribute 根据gid找不到数据 id = %s, moveItemGid = %s, targetItemGid = %s, itemNum = %s, targetItemNum = %s, quickOperationItemData_move = %s, quickOperationItemData_target = %s", itemId, moveItemGid, targetItemGid, moveCmd.item.num, targetItem.num, quickOperationItemData_move or "nil", quickOperationItemData_target or "nil"))
          local allItemDatas = quickOperationDataInfo:GetAllItemDatas()
          for gid, data in pairs(allItemDatas) do
            logerror(string.format("AssemblyQuickOperationMainView:_ReDistribute 遍历==》 key=>gid = %s, gid = %s, id = %s, buyNum = %s, moveNum = %s", gid, data.gid, data.id, data.buyNum, data.moveNum))
          end
        end
      end
    end
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 660-669.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnGetItemCount]
AssemblyQuickOperationMainView.OnGetItemCount = function(self)
  local count = 0
  if self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Medicine then
    count = table.nums(Module.ArmedForce.Config.EAssemblyDispensingMedicineType) or 0
  elseif self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    local weaponDatas = self:_GetWeaponDatas()
    count = #weaponDatas
  end
  return count
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 671-685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnProcessItemWidget]
AssemblyQuickOperationMainView.OnProcessItemWidget = function(self, position, itemWidget)
  if self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Medicine then
    local dispensingMedicineType = Module.ArmedForce.Config.EAssemblyDispensingMedicineType[position]
    if not dispensingMedicineType then
      return
    end
    itemWidget:SetData(dispensingMedicineType, self._myCurSubViewType)
  elseif self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    local weaponDatas = self:_GetWeaponDatas()
    local weapon = weaponDatas[position]
    if weapon then
      itemWidget:SetData(weapon.InSlot.SlotType, self._myCurSubViewType)
    end
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 689-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnOperationItemAddClicked]
AssemblyQuickOperationMainView.OnOperationItemAddClicked = function(self, type, operateItemView, specifyNum)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
  local operateItem = operateItemView.item
  local itemId = operateItem.id
  if not operateItem or not self._bCanOperate then
    return
  end
  local result = self:_IncreaseItemViewProcess(type, itemId, specifyNum)
  if result then
    self._bShowBtn = true
    self:_RefreshNeedBuyItemView(itemId)
    self:_RefreshCapacity()
    self:_RefreshAllBtn()
    Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(itemId)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 707-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnOperationItemAdd_DepositoryNum]
AssemblyQuickOperationMainView.OnOperationItemAdd_DepositoryNum = function(self, type, itemId, specifyNum)
  local quickOperationDataInfo = ArmedForceField:GetQuickOperationDataInfo(itemId)
  if not quickOperationDataInfo then
    logerror("AssemblyQuickOperationMainView:OnOperationItemAdd_DepositoryNum  'quickOperationDataInfo' is nil", itemId)
    return
  end
  if not self._bCanOperate then
    return
  end
  local remainDepositoryNum = quickOperationDataInfo:GetDepositoryNum()
  local curSpecifyNum = math.min(remainDepositoryNum, specifyNum)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
  local result = self:_IncreaseItemViewProcess(type, itemId, curSpecifyNum)
  self._bShowBtn = true
  self:_RefreshAllBtn()
  if result then
    self:_RefreshNeedBuyItemView(itemId)
    self:_RefreshCapacity()
    Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(itemId)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 736-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnOperationItemAdd_DepositoryZeroNum]
AssemblyQuickOperationMainView.OnOperationItemAdd_DepositoryZeroNum = function(self)
  self._bShowBtn = true
  self:_RefreshAllBtn()
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 741-811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnOperationItemViewDecreaseClicked]
AssemblyQuickOperationMainView.OnOperationItemViewDecreaseClicked = function(self, operateItemView)
  local operateItem = operateItemView.item
  if not operateItem or not self._bCanOperate then
    return
  end
  local itemId = operateItemView.item.id
  local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(itemId)
  local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(itemId)
  local operateNum = quickOperationDataInfo:GetOperationNum()
  if 0 < operateNum then
    local allItemDatasMap = quickOperationDataInfo:GetAllItemDatas()
    local allItemDatasList = table.tolist(allItemDatasMap)
    table.sort(allItemDatasList, function(a, b)
      if a.gid > 1.0E18 and b.gid > 1.0E18 then
        return a.buyNum > b.buyNum
      end
      if a.gid > 1.0E18 then
        return false
      end
      if b.gid > 1.0E18 then
        return true
      end
      return a.gid > b.gid
    end)
    local decreaseNum = quickOperationDataInfo:GetAddNum()
    for _, itemData in ipairs(allItemDatasList) do
      if 0 < decreaseNum then
        local item = Server.InventoryServer:GetItemByGid(itemData.gid, ESlotGroup.Preset)
        if item and item.id == itemId then
          local operationDecreaseNum = math.min(decreaseNum, item.num)
          decreaseNum = decreaseNum - operationDecreaseNum
          local result = self:_DecreaseItemProcess(item, operationDecreaseNum)
          if result then
            self._bShowBtn = true
          end
        end
      end
    end
    self:_RefreshNeedBuyItemView(itemId)
    self:_RefreshCapacity()
    self:_RefreshAllBtn()
    Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(itemId)
  else
    local tips = ""
    local unlockInfos = goods:GetUnlockInfos()
    local unlockShop = unlockInfos.shopInfo == nil and true or unlockInfos.shopInfo.bUnlock
    local unlockAuction = unlockInfos.auctionInfo == nil and true or unlockInfos.auctionInfo.bUnlock
    local depositoryTotalNum = quickOperationDataInfo:GetDepositoryNum()
    if 0 < depositoryTotalNum then
      tips = Module.ArmedForce.Config.Loc.TheItemHasNotBeenAdded
    elseif not unlockShop and not unlockAuction then
      tips = Module.ArmedForce.Config.Loc.IsLock
    elseif unlockShop and not unlockAuction then
      tips = unlockInfos.auctionInfo.unlockTips
    elseif not unlockShop and unlockAuction then
      tips = unlockInfos.shopInfo.unlockTips
    end
    Module.CommonTips:ShowSimpleTip(tips)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 814-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnDragLeaveAssemblyBackpack]
AssemblyQuickOperationMainView.OnDragLeaveAssemblyBackpack = function(self, bLeave)
  if bLeave then
    self._wtAssemblyDrag:BP_SetType(1)
  else
    self._wtAssemblyDrag:BP_SetType(0)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 823-825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnGlobalItemDragStart]
AssemblyQuickOperationMainView.OnGlobalItemDragStart = function(self)
  self._wtAssemblyDrag:SelfHitTestInvisible()
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 828-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnGlobalItemDrop]
AssemblyQuickOperationMainView.OnGlobalItemDrop = function(self)
  self._wtAssemblyDrag:Collapsed()
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 833-841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnGlobalItemDragCancelled]
AssemblyQuickOperationMainView.OnGlobalItemDragCancelled = function(self, curDragDropInfo, operation, pointerEvent)
  self._wtAssemblyDrag:Collapsed()
  local absolutePoint = pointerEvent:GetScreenSpacePosition()
  local bInside = ULuaHudHelperLibrary.CheckAbsolutePointInsideWidget(self._wtAssemblyBackpack, absolutePoint)
  if not bInside then
    local item = curDragDropInfo.item
    self:_OnDecreaseItem(item)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 844-847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnItemDoubleClicked]
AssemblyQuickOperationMainView.OnItemDoubleClicked = function(self, itemWidget)
  local item = itemWidget.item
  self:_OnDecreaseItem(item)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 851-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnDecreaseItem]
AssemblyQuickOperationMainView.OnDecreaseItem = function(self, item)
  if not item then
    return
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
  local operateItem = item
  local itemId = operateItem.id
  if not operateItem or not self._bCanOperate then
    return
  end
  local decreaseNum = operateItem.num
  local result = self:_DecreaseItemProcess(operateItem, decreaseNum)
  if result then
    self._bShowBtn = true
    self:_RefreshNeedBuyItemView(itemId)
    self:_RefreshCapacity()
    self:_RefreshAllBtn()
    Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(itemId)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 873-903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshNeedBuyItemView]
AssemblyQuickOperationMainView.RefreshNeedBuyItemView = function(self, itemId)
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if slotGroupId ~= ESlotGroup.OutFit then
    local quickOperationDataInfo = ArmedForceField:GetQuickOperationDataInfo(itemId)
    if not quickOperationDataInfo then
      return
    end
    local allMatchItems = Server.InventoryServer:GetItemsById(itemId, ESlotGroup.Preset)
    for index, item in ipairs(allMatchItems) do
      local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(item.gid)
      if quickOperationItemData then
        local buyNum = quickOperationItemData.buyNum
        local bNeedBuy = 0 < buyNum
        local bChanged = item.bNeedBuy ~= bNeedBuy
        if bChanged then
          local slot = item.InSlot
          local slotView = self:_GetSlotView(slot.SlotType)
          local itemView = slotView:GetViewByItem(item)
          if itemView then
            item:GetRawPropInfo().bNeedBuy = bNeedBuy
            item.bNeedBuy = bNeedBuy
            itemView:RefreshView()
          end
        end
      end
    end
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 906-950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_TryIncreaseProcess]
AssemblyQuickOperationMainView.TryIncreaseProcess = function(self, type, quickOperationDataInfo, specifyNum)
  local itemId = quickOperationDataInfo:GetItemId()
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  local totalNeedNum = quickOperationDataInfo:GetAddNum()
  local needNum = specifyNum or totalNeedNum
  local maxStackCount = quickOperationDataInfo:GetMaxStackCount()
  local slotIncreaseDataMap = {}
  ArmedForceField:SetShowQuickOperationTipsed(false)
  if self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Bullet and not specifyNum then
    local fCalculateOperateNum, fTryGetOperateNum
    if slotGroupId == ESlotGroup.OutFit then
      fTryGetOperateNum = QuickOperationLogic.TryGetOperateNum_Outfit
    else
      fTryGetOperateNum = QuickOperationLogic.TryGetOperateNum
    end
    local bulletToWeaponNeedNum = self:_CheckBulletToWeaponFilled(type)
    while 0 < bulletToWeaponNeedNum do
      local operateNum = fTryGetOperateNum(quickOperationDataInfo, bulletToWeaponNeedNum, maxStackCount)
      if operateNum ~= 0 then
        self:_OnAddBulletToWeapon(type, quickOperationDataInfo, operateNum, slotIncreaseDataMap)
        bulletToWeaponNeedNum = bulletToWeaponNeedNum - operateNum
      else
        break
      end
    end
  end
  local fCalculateOperateNum, fTryGetOperateNum
  if slotGroupId == ESlotGroup.OutFit then
    fCalculateOperateNum = QuickOperationLogic.CalculateOperateNum_Outfit
    fTryGetOperateNum = QuickOperationLogic.TryGetOperateNum_Outfit
  else
    fCalculateOperateNum = QuickOperationLogic.CalculateOperateNum
    fTryGetOperateNum = QuickOperationLogic.TryGetOperateNum
  end
  needNum = QuickOperationLogic.TryIncreaseToSlot(quickOperationDataInfo, needNum, slotIncreaseDataMap, fCalculateOperateNum, fTryGetOperateNum)
  return slotIncreaseDataMap, needNum
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 953-985.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_IncreaseItemViewProcess]
AssemblyQuickOperationMainView.IncreaseItemViewProcess = function(self, type, itemId, specifyNum)
  local quickOperationDataInfo = ArmedForceField:GetQuickOperationDataInfo(itemId)
  if not quickOperationDataInfo then
    logerror("AssemblyQuickOperationMainView:_IncreaseItemProcess  'quickOperationDataInfo' is nil", itemId)
    return
  end
  local slotIncreaseDataMap, needNum = self:_TryIncreaseProcess(type, quickOperationDataInfo, specifyNum)
  for slotType, slotIncreaseData in pairs(slotIncreaseDataMap) do
    for index, itemViewData in ipairs(slotIncreaseData) do
      local item = itemViewData.item
      local operateNum = itemViewData.operateNum
      if item then
        local slotView = self:_GetSlotView(item.InSlot.SlotType)
        local itemView = slotView:GetViewByItem(item)
        if not itemView then
          local targetLoc = item.InSlot:GetItemLocation(item)
          itemView = slotView:AddItem(item, targetLoc, targetLoc.bRotated)
        end
        if itemView then
          itemView:RefreshView()
          Timer.DelayCall(0, function()
            itemView:HighlightItem()
          end)
          self._wtMainScrollBox:ScrollWidgetIntoView(itemView, true, EDescendantScrollDestination.IntoView)
        end
      end
    end
  end
  return not table.isempty(slotIncreaseDataMap)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 987-991.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_CheckRemoveItem]
AssemblyQuickOperationMainView.CheckRemoveItem = function(self, operateItem)
  local presetMainContainerSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
  local targetLoc = presetMainContainerSlot:TryFindLocationForItem(operateItem)
  return targetLoc
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1046-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnOnOperationItemViewUpDatePropInfo]
AssemblyQuickOperationMainView.OnOnOperationItemViewUpDatePropInfo = function(self, oldItem, newPropInfo)
  if oldItem and newPropInfo then
    local slot = oldItem.InSlot
    if slot then
      local slotView = self:_GetSlotView(slot.SlotType)
      local newLoc = slot:GetItemLocation(oldItem)
      if newLoc then
        slotView:RemoveItem(oldItem)
        Server.InventoryServer:RemoveItemFromList(oldItem.gid, ESlotGroup.Preset)
        oldItem:RemoveSelf()
        local operateItem = ItemBase:NewIns(newPropInfo.id)
        operateItem:SetRawPropInfo(newPropInfo)
        operateItem:AddToSlot(slot)
        Server.InventoryServer:AddItemToList(operateItem, slot)
        local pbLocation = newLoc:ToPbLocation()
        local targetLoc = slot:SetItemPosFromPb(operateItem, pbLocation)
        operateItem:FreshRawPropInfoByLoc(targetLoc)
        local operateItemView = slotView:AddItem(operateItem, targetLoc, targetLoc.bRotated)
      end
    end
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1073-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_DecreaseItemProcess]
AssemblyQuickOperationMainView.DecreaseItemProcess = function(self, operateItem, decreaseNum)
  if decreaseNum > operateItem.num then
    logerror("AssemblyQuickOperationMainView:_DecreaseItemProcess 减少的数量大于当前item的数量", operateItem.name, operateItem.id, operateItem.gid, operateItem.num, decreaseNum)
    return false
  end
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  local bRemove = decreaseNum == operateItem.num
  local itemId = operateItem.id
  local quickOperationDataInfo = ArmedForceField:GetQuickOperationDataInfo(itemId)
  if quickOperationDataInfo then
    local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(operateItem.gid)
    if quickOperationItemData and bRemove and not operateItem.bNeedBuy and slotGroupId ~= ESlotGroup.OutFit then
      local targetLoc = self:_CheckRemoveItem(operateItem)
      if not targetLoc then
        Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.PutBackFailedByInventorySpaceLacking)
        return false
      end
    end
  elseif bRemove then
    local targetLoc = self:_CheckRemoveItem(operateItem)
    if not targetLoc and slotGroupId ~= ESlotGroup.OutFit then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.PutBackFailedByInventorySpaceLacking)
      return false
    end
    Module.CommonTips:ShowSimpleTip(string.format(Module.ArmedForce.Config.Loc.AlreadyReturnedToWarehouse, operateItem.name))
  end
  if quickOperationDataInfo then
    QuickOperationLogic.CalculateOperateNum(quickOperationDataInfo, operateItem, -decreaseNum)
    if quickOperationDataInfo.itemMainType == EItemType.Medicine and bRemove and not operateItem.bNeedBuy then
      quickOperationDataInfo:AddDepositoryPropInfo(operateItem:GetRawPropInfo())
    end
  end
  if bRemove then
    local slot = operateItem.InSlot
    if slot then
      local slotView = self:_GetSlotView(slot.SlotType)
      local operateNum = operateItem.num
      slotView:RemoveItem(operateItem)
      Server.InventoryServer:RemoveItemFromList(operateItem.gid, ESlotGroup.Preset)
      operateItem:RemoveSelf()
    else
      local loc
      logerror("AssemblyQuickOperationMainView:_DecreaseItemProcess slot is nil", bRemove, operateItem.name, operateItem.id, operateItem.gid, operateItem.num, decreaseNum)
    end
  else
    operateItem:ClientSetNum(operateItem.num - decreaseNum)
    if quickOperationDataInfo then
      local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(operateItem.gid)
      if quickOperationItemData then
        local buyNum = quickOperationItemData.buyNum
        local bNeedBuy = 0 < buyNum
        local slot = operateItem.InSlot
        local slotView = self:_GetSlotView(slot.SlotType)
        local itemView = slotView:GetViewByItem(operateItem)
        if itemView then
          operateItem.bNeedBuy = bNeedBuy
          itemView:RefreshView()
          Timer.DelayCall(0, function()
            itemView:HighlightItem()
          end)
        end
      end
    end
  end
  return true
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1148-1159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshPlayerContainerItems].<upvalue:fCheckAllItemsValidity>
AssemblyQuickOperationMainView.RefreshPlayerContainerItems = function(t)
  local gid2ItemMap = {}
  local length = #t
  for i = length, 1, -1 do
    local item = t[i]
    if not gid2ItemMap[item.gid] and item.InSlot and item.InSlot:GetItemLocation(item) then
      gid2ItemMap[item.gid] = item
    else
      table.remove(t, i)
    end
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1161-1172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshPlayerContainerItems].<upvalue:fSplitTable>
AssemblyQuickOperationMainView.RefreshPlayerContainerItems__L1161_1172 = function(t, n)
  local result = {}
  local group = {}
  for i, value in ipairs(t) do
    table.insert(group, value)
    if #group == n or i == #t then
      table.insert(result, group)
      group = {}
    end
  end
  return result
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1175-1184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:InitContainerItems]
AssemblyQuickOperationMainView.InitContainerItems = function(self)
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if slotGroupId == ESlotGroup.OutFit then
    self:InitOutfitContainerItems()
  else
    self:InitPlayerContainerItems()
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1186-1242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:InitPlayerContainerItems]
AssemblyQuickOperationMainView.InitPlayerContainerItems = function(self)
  self._bCanOperate = false
  self._allItems = {}
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()

  local function fSetSlotView(slotType)
    local bInit = true
    local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
    presetSlot:ResetSlot()
    local playerContainerSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
    if slotType == ESlotType.Pocket then
      presetSlot:InitPocketContainer()
    else
      local containerType = playerContainerSlot:GetContainerType()
      local playerEquipContainerSlot = Server.InventoryServer:GetSlot(containerType, slotGroupId)
      local presetBindEquipSlot = Server.InventoryServer:GetSlot(containerType, ESlotGroup.Preset)
      presetBindEquipSlot:ResetSlot()
      local equipment = playerEquipContainerSlot:GetEquipItem()
      if equipment then
        if containerType == ESlotType.SafeBox then
          local itemFeature = equipment:GetFeature(EFeatureType.Equipment)
          if itemFeature:GetExpiredStatus() then
            bInit = false
          end
        end
        if bInit then
          presetSlot:InitContainerByEquipmentId(equipment.id)
          local presetEquiment = ItemBase:NewIns(equipment.id)
          local propInfo = {}
          local rawPropInfo = equipment:GetRawPropInfo()
          if rawPropInfo then
            deepcopy(propInfo, rawPropInfo)
            presetEquiment:SetRawPropInfo(propInfo)
          end
          presetEquiment:AddToSlot(presetBindEquipSlot)
          Server.InventoryServer:AddItemToList(presetEquiment, presetBindEquipSlot)
        end
      end
    end
    if bInit then
      local items = playerContainerSlot:GetItems()
      table.append(self._allItems, items)
    end
    local containerView = self:_GetContainerView(slotType)
    containerView:RefreshView()
    containerView:_CheckContainerSlotVisibility()
  end

  fSetSlotView(ESlotType.ChestHangingContainer)
  fSetSlotView(ESlotType.Pocket)
  fSetSlotView(ESlotType.BagContainer)
  fSetSlotView(ESlotType.SafeBoxContainer)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1244-1298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:InitOutfitContainerItems]
AssemblyQuickOperationMainView.InitOutfitContainerItems = function(self)
  self._bCanOperate = false
  self._allItems = {}
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()

  local function fSetSlotView(slotType)
    local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
    presetSlot:ResetSlot()
    local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(slotType)
    if equipPosition and not table.isempty(equipPosition.load_props) then
      for _, propInfo in ipairs(equipPosition.load_props) do
        local newPropInfo = {}
        deepcopy(newPropInfo, propInfo)
        newPropInfo.bNeedBuy = false
        local item = ItemBase:New(newPropInfo.id)
        item:SetRawPropInfo(newPropInfo)
        table.insert(self._allItems, item)
      end
    end
    if slotType == ESlotType.Pocket then
      presetSlot:InitPocketContainer()
    else
      local containerType = presetSlot:GetContainerType()
      local presetBindEquipSlot = Server.InventoryServer:GetSlot(containerType, ESlotGroup.Preset)
      presetBindEquipSlot:ResetSlot()
      local containerEquipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(containerType)
      if containerEquipPosition and not table.isempty(containerEquipPosition.load_props) then
        local equipPropInfo = containerEquipPosition.load_props[1]
        if equipPropInfo then
          presetSlot:InitContainerByEquipmentId(equipPropInfo.id)
          local presetEquiment = ItemBase:NewIns(equipPropInfo.id)
          local propInfo = {}
          if equipPropInfo then
            deepcopy(propInfo, equipPropInfo)
            presetEquiment:SetRawPropInfo(propInfo)
          end
          presetEquiment:AddToSlot(presetBindEquipSlot)
          Server.InventoryServer:AddItemToList(presetEquiment, presetBindEquipSlot)
        end
      end
    end
    local containerView = self:_GetContainerView(slotType)
    containerView:RefreshView()
    containerView:_CheckContainerSlotVisibility()
  end

  fSetSlotView(ESlotType.ChestHangingContainer)
  fSetSlotView(ESlotType.Pocket)
  fSetSlotView(ESlotType.BagContainer)
  fSetSlotView(ESlotType.SafeBoxContainer)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1300-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshContainerItems]
AssemblyQuickOperationMainView.RefreshContainerItems = function(self)
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if slotGroupId == ESlotGroup.OutFit then
    self:_RefreshOutfitContainerItems()
  else
    self:_RefreshPlayerContainerItems()
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1311-1376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshPlayerContainerItems]
AssemblyQuickOperationMainView.RefreshPlayerContainerItems__L1311_1376 = function(self)
  local interval = 0.2
  local maxNum = 100
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  local allQuickOperationDataInfo = ArmedForceField:GetAllQuickOperationDataInfo()
  fCheckAllItemsValidity(self._allItems)
  local groups = fSplitTable(self._allItems, maxNum)
  if 0 < #groups then
    for i, group in ipairs(groups) do
      loginfo("AssemblyQuickOperationMainView:InitContainerItems Groups ======================================> group:", i)
      Timer.DelayCall(i * interval, function()
        for index, item in ipairs(group) do
          local slotType = item.InSlot.SlotType
          local slotView = self:_GetSlotView(slotType)
          local newLoc = item.InSlot:GetItemLocation(item)
          if newLoc then
            local itemMainType = ItemHelperTool.GetMainTypeById(item.id)
            local quickOperationDataInfo = allQuickOperationDataInfo[item.id]
            local operateItem = ItemBase:NewIns(item.id)
            local gid = item.gid
            local propInfo = {}
            local rawPropInfo = item:GetRawPropInfo()
            if rawPropInfo then
              local groupId = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
              if slotGroupId == groupId and quickOperationDataInfo and quickOperationDataInfo.itemMainType == EItemType.Medicine then
                local depositoryPropInfo = quickOperationDataInfo:GetDepositoryPropInfo(item.gid)
                if depositoryPropInfo then
                  rawPropInfo = depositoryPropInfo
                end
              end
              if rawPropInfo then
                deepcopy(propInfo, rawPropInfo)
                propInfo.gid = gid
                operateItem:SetRawPropInfo(propInfo)
              end
            end
            if operateItem then
              local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
              operateItem:AddToSlot(presetSlot)
              Server.InventoryServer:AddItemToList(operateItem, presetSlot)
              local pbLocation = newLoc:ToPbLocation()
              local targetLoc = presetSlot:SetItemPosFromPb(operateItem, pbLocation)
              operateItem:FreshRawPropInfoByLoc(targetLoc)
              local operateItemView = slotView:AddItem(operateItem, targetLoc, targetLoc.bRotated)
              if quickOperationDataInfo then
                quickOperationDataInfo:CalculateMoveNum(operateItem, operateItem.num)
                Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(item.id)
              end
            end
          end
        end
        if #groups == i then
          self._bCanOperate = true
        end
        self:_RefreshCapacity()
      end, self)
    end
  else
    self._bCanOperate = true
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1378-1437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_RefreshOutfitContainerItems]
AssemblyQuickOperationMainView.RefreshOutfitContainerItems = function(self)
  local interval = 0.2
  local maxNum = 100
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  local allQuickOperationDataInfo = ArmedForceField:GetAllQuickOperationDataInfo()
  local groups = fSplitTable(self._allItems, maxNum)
  if 0 < #groups then
    for i, group in ipairs(groups) do
      loginfo("AssemblyQuickOperationMainView:InitContainerItems Groups ======================================> group:", i)
      Timer.DelayCall(i * interval, function()
        for index, item in ipairs(group) do
          local propInfo = item:GetRawPropInfo()
          local slotType = propInfo.position
          local slotView = self:_GetSlotView(slotType)
          local quickOperationDataInfo = allQuickOperationDataInfo[item.id]
          if item then
            local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
            item:AddToSlot(presetSlot)
            Server.InventoryServer:AddItemToList(item, presetSlot)
            local targetLoc = presetSlot:SetItemPosFromPb(item, propInfo.loc)
            local operateItemView = slotView:AddItem(item, targetLoc, targetLoc.bRotated)
          end
          if quickOperationDataInfo then
            quickOperationDataInfo:CalculateNum_Outfit(item, item.num)
            Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(item.id)
          end
        end
        if #groups == i then
          self._bCanOperate = true
        end
        self:_RefreshCapacity()
      end, self)
    end
  else
    self._bCanOperate = true
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1441-1445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:OnAnimFinished]
AssemblyQuickOperationMainView.OnAnimFinished = function(self, anim)
  if anim == self.WBP_AssemblyStorageDefault_in then
    Module.ArmedForce.Config.evtArmedForceQuickOperationOpenFinish:Invoke()
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1453-1467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_GetWeaponDatas]
AssemblyQuickOperationMainView.GetWeaponDatas = function(self)
  local weaponDatas = {}

  local function fCheckWeaponBySlotType(slotType)
    local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
    local weaponSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
    local weapon = weaponSlot:GetEquipItem()
    table.insert(weaponDatas, weapon)
  end

  fCheckWeaponBySlotType(ESlotType.MainWeaponLeft)
  fCheckWeaponBySlotType(ESlotType.MainWeaponRight)
  fCheckWeaponBySlotType(ESlotType.Pistrol)
  return weaponDatas
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1470-1480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_CheckBulletToWeaponFilled]
AssemblyQuickOperationMainView.CheckBulletToWeaponFilled = function(self, type)
  local needNum = 0
  local slot = Server.InventoryServer:GetSlot(type, ESlotGroup.Preset)
  local equipItem = slot:GetEquipItem()
  if equipItem then
    local currentBulletNum, capacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(equipItem:GetRawPropInfo())
    needNum = capacity - currentBulletNum
  end
  return needNum
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1483-1560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnAddBulletToWeapon]
AssemblyQuickOperationMainView.OnAddBulletToWeapon = function(self, type, quickOperationDataInfo, num, slotIncreaseDataMap)
  if 0 < num then
    local operateNum = num
    if quickOperationDataInfo then
      local slot = Server.InventoryServer:GetSlot(type, ESlotGroup.Preset)
      local equipItem = slot:GetEquipItem()
      if equipItem then
        declare_if_nil(slotIncreaseDataMap, type, {})
        table.insert(slotIncreaseDataMap[type], {operateNum = operateNum})
        local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
        if slotGroupId == ESlotGroup.OutFit then
          quickOperationDataInfo:CalculateWeaponBulletMoveNum_Outfit(equipItem, operateNum)
          operateNum = 0
        else
          local remainDepositoryNum = quickOperationDataInfo:GetDepositoryNum()
          if 0 < remainDepositoryNum then
            local operateDepositoryNum = math.min(remainDepositoryNum, operateNum)
            quickOperationDataInfo:CalculateWeaponBulletMoveNum(equipItem, operateDepositoryNum)
            operateNum = operateNum - operateDepositoryNum
          end
          if 0 < operateNum then
            local opeartionBuyNum = operateNum
            if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
              local arenaShopLimitType = quickOperationDataInfo:GetArenaShopLimitType()
              if 0 < arenaShopLimitType then
                local limitGroupData = Module.ArmedForce.Field:GetlimitGroupDataByType(arenaShopLimitType)
                if limitGroupData then
                  local curUsedLimitNum = limitGroupData.usedLimitNum
                  local curTotalLimitNum = limitGroupData.totalLimitNum
                  local remainLimitNum = curTotalLimitNum - curUsedLimitNum
                  opeartionBuyNum = math.min(remainLimitNum, opeartionBuyNum)
                  limitGroupData.usedLimitNum = limitGroupData.usedLimitNum + opeartionBuyNum
                  declare_if_nil(limitGroupData, "buyNum", 0)
                  limitGroupData.buyNum = math.max(0, limitGroupData.buyNum + opeartionBuyNum)
                  Module.ArmedForce.Field:SetlimitGroupDataByType(arenaShopLimitType, limitGroupData)
                else
                  logerror("AssemblyQuickOperationMainView:_OnAddBulletToWeapon 增加 找不到限购data，数据有问题", arenaShopLimitType, quickOperationDataInfo:GetItemId(), type)
                end
              end
            end
            quickOperationDataInfo:CalculateWeaponBulletBuyNum(equipItem, opeartionBuyNum)
          end
        end
        local bullets = WeaponAssemblyTool.GetWeaponBullets(equipItem:GetRawPropInfo())
        local bAdd = false
        if not table.isempty(bullets) then
          for _, bulletPropInfo in ipairs(bullets) do
            if bulletPropInfo.id == quickOperationDataInfo:GetItemId() then
              bulletPropInfo.num = bulletPropInfo.num + num
              bAdd = true
            end
          end
        end
        if not bAdd then
          local bulletPropInfo = pb.PropInfo:New()
          bulletPropInfo.id = quickOperationDataInfo:GetItemId()
          bulletPropInfo.gid = GetGid()
          bulletPropInfo.num = num
          local load_bullets = equipItem:GetRawPropInfo().weapon.load_bullets
          table.insert(load_bullets, bulletPropInfo)
        end
        Module.CommonTips:ShowSimpleTip(StringUtil.PluralTextFormat(Module.ArmedForce.Config.Loc.AutoLoadBulletToWeapon, {
          num = num,
          name = equipItem.name
        }))
        local desc = WeaponAssemblyTool.PropInfo_To_Desc(equipItem:GetRawPropInfo())
        equipItem:SetRawDescObj(desc)
      end
    end
    Module.ArmedForce.Config.evtWeaponBulletDataChanged:Invoke(type, true)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1563-1703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnRemoveBulletForWeapon]
AssemblyQuickOperationMainView.OnRemoveBulletForWeapon = function(self, type)
  ArmedForceField:SetShowQuickOperationTipsed(true)
  local slot = Server.InventoryServer:GetSlot(type, ESlotGroup.Preset)
  local equipItem = slot:GetEquipItem()
  if equipItem and self._bCanOperate then
    local weaponGid = equipItem.gid
    local bullets = WeaponAssemblyTool.GetWeaponBullets(equipItem:GetRawPropInfo())
    if not table.isempty(bullets) then
      local result = true
      local itemviewMap = {}
      for _, bulletPropInfo in ipairs(bullets) do
        local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(bulletPropInfo.id)
        if quickOperationDataInfo then
          local itemId = quickOperationDataInfo:GetItemId()
          local maxStackCount = quickOperationDataInfo:GetMaxStackCount()
          local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(weaponGid)
          if quickOperationItemData then
            local buyNum = quickOperationItemData.buyNum
            local moveNum = quickOperationItemData.moveNum
            local needNum = buyNum + moveNum
            declare_if_nil(itemviewMap, bulletPropInfo.id, {
              weaponGid = weaponGid,
              originalBuyNum = buyNum,
              originalMoveNum = moveNum,
              slotIncreaseDataMap = {}
            })
            
            local function fTryGetOperateNum(quickOperationDataInfo, inNeedNum, maxStackCount)
              return inNeedNum
            end
            
            needNum = QuickOperationLogic.TryIncreaseToSlot(quickOperationDataInfo, needNum, itemviewMap[bulletPropInfo.id].slotIncreaseDataMap, nil, fTryGetOperateNum)
            if 0 < needNum then
              result = false
            end
          end
        end
      end
      loginfo("AssemblyQuickOperationMainView [子弹右键] 卸下到身上", result and "成功" or "失败")
      if result then
        for bulletId, data in pairs(itemviewMap) do
          local originalBuyNum = data.originalBuyNum
          local originalMoveNum = data.originalMoveNum
          local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(bulletId)
          local slotIncreaseDataMap = data.slotIncreaseDataMap
          for slotType, slotIncreaseData in pairs(slotIncreaseDataMap) do
            for index, itemViewData in ipairs(slotIncreaseData) do
              local item = itemViewData.item
              local operateNum = itemViewData.operateNum
              if item then
                local slotView = self:_GetSlotView(item.InSlot.SlotType)
                local itemView = slotView:GetViewByItem(item)
                if not itemView then
                  local targetLoc = item.InSlot:GetItemLocation(item)
                  itemView = slotView:AddItem(item, targetLoc, targetLoc.bRotated)
                end
                if itemView then
                  do
                    local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
                    if slotGroupId == ESlotGroup.OutFit then
                      if 0 < operateNum and 0 < originalMoveNum then
                        local curMoveNum = math.min(operateNum, originalMoveNum)
                        originalMoveNum = originalMoveNum - curMoveNum
                        operateNum = operateNum - curMoveNum
                        quickOperationDataInfo:RemoveWeaponBulletMoveNum_Outfit(equipItem, item, curMoveNum)
                      end
                    else
                      if 0 < operateNum and 0 < originalMoveNum then
                        local curMoveNum = math.min(operateNum, originalMoveNum)
                        originalMoveNum = originalMoveNum - curMoveNum
                        operateNum = operateNum - curMoveNum
                        quickOperationDataInfo:RemoveWeaponBulletMoveNum(equipItem, item, curMoveNum)
                      end
                      if 0 < operateNum and 0 < originalBuyNum then
                        local curBuyNum = math.min(operateNum, originalBuyNum)
                        originalBuyNum = originalBuyNum - curBuyNum
                        operateNum = operateNum - curBuyNum
                        quickOperationDataInfo:RemoveWeaponBulletBuyNum(equipItem, item, curBuyNum)
                      end
                    end
                    Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(quickOperationDataInfo:GetItemId())
                    itemView:RefreshView()
                    self:_RefreshNeedBuyItemView(bulletId)
                    Timer.DelayCall(0, function()
                      itemView:HighlightItem()
                    end)
                    self._wtMainScrollBox:ScrollWidgetIntoView(itemView, true, EDescendantScrollDestination.IntoView)
                  end
                end
              end
            end
          end
        end
        equipItem:GetRawPropInfo().weapon.load_bullets = {}
        local desc = WeaponAssemblyTool.PropInfo_To_Desc(equipItem:GetRawPropInfo())
        equipItem:SetRawDescObj(desc)
        self._bShowBtn = true
        self:_RefreshAllBtn()
        Module.ArmedForce.Config.evtWeaponBulletDataChanged:Invoke(type, true)
      else
        Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SpaceInsufficientUnableToUnloadBullets)
        for bulletId, data in pairs(itemviewMap) do
          local originalBuyNum = data.originalBuyNum
          local originalMoveNum = data.originalMoveNum
          local quickOperationDataInfo = Module.ArmedForce:GetQuickOperationDataInfo(bulletId)
          local slotIncreaseDataMap = data.slotIncreaseDataMap
          for slotType, slotIncreaseData in pairs(slotIncreaseDataMap) do
            for index, itemViewData in ipairs(slotIncreaseData) do
              local item = itemViewData.item
              local operateNum = itemViewData.operateNum
              logwarning(string.format("AssemblyQuickOperationMainView [子弹右键] 还原 ==> id = %s, 原购买数 = %s, 原移动数 = %s, item数 = %s, 操作数 = %s", bulletId, originalBuyNum, originalMoveNum, item.num, operateNum))
              if item then
                item:ClientSetNum(item.num - operateNum)
                local slotView = self:_GetSlotView(item.InSlot.SlotType)
                local itemView = slotView:GetViewByItem(item)
                if 0 < item.num then
                  logwarning(string.format("AssemblyHDQuickOperationMainView [子弹右键] 还原成功 ==> item数 = %s", item.num))
                  if itemView then
                    itemView:RefreshView()
                  end
                else
                  logwarning(string.format("AssemblyHDQuickOperationMainView [子弹右键] 还原成功 ==> item数 = %s, 并移除！！！", item.num))
                  if itemView then
                    slotView:RemoveItem(item)
                  end
                  Server.InventoryServer:RemoveItemFromList(item.gid, ESlotGroup.Preset)
                  item:RemoveSelf()
                end
                Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(quickOperationDataInfo:GetItemId())
              end
            end
          end
        end
      end
    end
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1706-1710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_OnFinishQuickOperationData]
AssemblyQuickOperationMainView.OnFinishQuickOperationData = function(self)
  self:_CanceProcessing()
  Module.ArmedForce.Config.evtArmedForceQuickOperationConfirmClicked:Invoke()
  Facade.UIManager:CloseUI(self)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1712-1716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:_CanceProcessing]
AssemblyQuickOperationMainView.CanceProcessing = function(self)
  self._bProcessing = false
  self._wtBtnConfirm:SetIsEnabledStyle(true)
  self:ReleaseTimer()
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1719-1721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:ScrollToSecendItem]
AssemblyQuickOperationMainView.ScrollToSecendItem = function(self)
  self._wtMedicineScrollBox:ScrollToIndexToScreen(2, 0, 0)
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1723-1729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:RefreshAllQuickOperationDataNeedBuyItemView]
AssemblyQuickOperationMainView.RefreshAllQuickOperationDataNeedBuyItemView = function(self)
  local allQuickOperationDataInfo = Module.ArmedForce.Field:GetAllQuickOperationDataInfo()
  for id, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
    self:_RefreshNeedBuyItemView(id)
  end
end

-- Original source @AssemblyQuickOperationMainView.lua, lines 1731-1737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyQuickOperationMainView][string:CloseMainPanel]
AssemblyQuickOperationMainView.CloseMainPanel = function(self)
  if self._bProcessing then
    logerror("AssemblyQuickOperationMainView:CloseMainPanel 快速配置应用中，返回失败！！！")
  else
    Facade.UIManager:CloseUI(self)
  end
end

return AssemblyQuickOperationMainView
