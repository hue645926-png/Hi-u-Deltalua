-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.DFHD.AssemblyHDQuickOperationMainView
-- Debug source: @AssemblyHDQuickOperationMainView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/DFHD/AssemblyHDQuickOperationMainView.lua
-- Native chunk: module_bytecode/000222_AssemblyHDQuickOperationMainView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local GPUINavigationStrategy_Hittest = import("GPUINavigationStrategy_Hittest")
local EGPInputType = import("EGPInputType")
local UGPUINavigationUtils = import("GPUINavigationUtils")
local UDFNavigationSelectorBase = import("DFNavigationSelectorBase")
local UGPInputDelegates = import("GPInputDelegates")
local ButtonName2ID = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig")
local CommonWidgetConfig = require("DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local CurrencyHelperTool = require("DFM.StandaloneLua.BusinessTool.CurrencyHelperTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local WarehouseContainerPanel_HD = require("DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD")
local QuickOperationLogic = require("DFM.Business.Module.ArmedForceModule.Logic.QuickOperation.QuickOperationLogic")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local InventoryNavManager = require("DFM.Business.Module.InventoryModule.Logic.InventoryNavManager")
local UDFMGameHudDelegates = import("DFMGameHudDelegates")
local EDescendantScrollDestination = import("EDescendantScrollDestination")
local ArmedForceField = Module.ArmedForce.Field
local EComp = CommonWidgetConfig.EIVWarehouseTempComponent
local EIVSlotPos = CommonWidgetConfig.EIVSlotPos
local EIVCompOrder = CommonWidgetConfig.EIVCompOrder
local EMouseCursor = import("EMouseCursor")
local AssemblyHDQuickOperationMainView = ui("AssemblyHDQuickOperationMainView")

function AssemblyHDQuickOperationMainView:Ctor()
  self._bCanOperate = false
  self._fOnConfirm = nil
  self._limitGroupInstanceId = nil
  self._wtMainRoot = self:Wnd("CanvasPanel_0", UIWidgetBase)
  self._wtSOLChallengeDFSizeBox = self:Wnd("DFSizeBox_115", UIWidgetBase)
  self._wtSOLChallengeRoot = self:Wnd("DFNamedSlot_SOLChallenge", UIWidgetBase)
  self._wtBtnConfirm = self:Wnd("WBP_CommonButtonV1S1", DFCommonButtonOnly)
  self._wtBtnConfirm:Event("OnClicked", self._OnBtnConfirmClicked, self)
  self._wtBtnConfirm:Event("OnDeClicked", self._OnBtnConfirmClicked, self)
  self._wtExchangeBtn = self:Wnd("WBP_DFCommonButtonV1S2", DFCommonButtonOnly)
  self._wtExchangeBtn:Event("OnClicked", self._OnExchangeClicked, self)
  self:_CanceProcessing()
  self:_InitContainerSlotViews()
  self:_DisabelHoverTipsFocus()
  self._wtMedicineScrollBox = UIUtil.WndWaterfallScrollBox(self, "wtWaterFallList", self._OnGetItemCount, self._OnProcessItemWidget)
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultSecondary)
  self._waitInputSummaryList = nil
end

function AssemblyHDQuickOperationMainView:OnOpen()
end

function AssemblyHDQuickOperationMainView:OnClose()
  self._limitGroupInstanceId = nil
  Facade.UIManager:ClearSubUIByParent(self, self._wtSOLChallengeRoot)
  Server.InventoryServer:ClearSlotGroup(ESlotGroup.Preset)
  Module.ArmedForce.Field:CleanWarehouseIVPoolByType(Module.ArmedForce.Config.EAssemblyWarehouseIVPoolType.QuickOperation)
end

function AssemblyHDQuickOperationMainView:OnActivate()
end

function AssemblyHDQuickOperationMainView:OnDeactivate()
  Facade.UIManager:ClearSubUIByParent(self, self._wtSOLChallengeRoot)
  Server.InventoryServer:ClearSlotGroup(ESlotGroup.Preset)
end

local EHallMainDisplayType = import("EHallMainDisplayType")

function AssemblyHDQuickOperationMainView:OnShowBegin()
  Module.CommonBar:BindBackHandler(self.CloseMainPanel, self)
  Module.Inventory:SetInvSlotViewType(Module.Inventory.Config.EInvSlotViewType.Assembly_QuickOperation)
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
  if IsHD() then
    self:_EnableNavigation()
    Module.CommonWidget:BindCommonIVInputLogic()
    Module.CommonWidget:SetGamepadSwapItem(false)
    self:_EnableInputTypeChangedHandle(true)
    Module.CommonWidget:EnableGamepadSwapItem(true)
    Module.CommonWidget:EnableGamepadCarryItemFromPop(true)
    Module.CommonWidget:EnableGamepadItemShortcutKey(true)
  end
  self._curShowTipsIndex = 0
end

function AssemblyHDQuickOperationMainView:OnShow()
  Server.ShopServer:SetLimitClicker(true)
end

function AssemblyHDQuickOperationMainView:OnHide()
  Server.ShopServer:SetLimitClicker(false)
end

function AssemblyHDQuickOperationMainView:OnHideBegin()
  Module.Inventory:SetInvSlotViewType(Module.Inventory.Config.EInvSlotViewType.Default)
  self:RemoveAllLuaEvent()
  self:ReleaseTimer()
  self:_SetAllSlotViewOnHide()
  Module.Inventory:UnregisterCommonClickBehavior()
  if IsHD() then
    self:_DisableNavigation()
    Module.CommonWidget:UnbindCommonIVInputLogic()
    Module.CommonWidget:SetGamepadSwapItem(false)
    Module.CommonWidget:StopFocusItemView()
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    self:_EnableInputTypeChangedHandle(false)
    Module.CommonWidget:EnableGamepadSwapItem(false)
    Module.CommonWidget:EnableGamepadCarryItemFromPop(false)
    Module.CommonWidget:EnableGamepadItemShortcutKey(false)
  end
  self:CloseHoverTips()
end

function AssemblyHDQuickOperationMainView:OnInitExtraData(subViewType, fOnConfirm)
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

function AssemblyHDQuickOperationMainView:_InitContainerSlotViews()
  local function fPostItemRefresh1(itemView)
    local function fOnItemViewClickedRCallback()
      self:_OnLeftDecClicked(itemView)
    end
    
    self:PostItemRefresh2(itemView, fOnItemViewClickedRCallback)
  end
  
  local function fPostEquipItemRefresh(itemView)
    if itemView.item then
      itemView:SetCustomInteractivity(true)
      itemView:EnableComponent(EComp.BottomLeftIconText, false)
      itemView:EnableComponent(EComp.BottomRightIconText, false)
      itemView:EnableComponent(EComp.TopRightIconText, false)
      itemView:SetHandleDrag(false)
      itemView:SetHandleDoubleClick(false)
      itemView:SetCppValue("bHandleClick", false)
      itemView:SetCppValue("bHandleClickR", false)
      local maskComponent = itemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVGreyMask, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
      if maskComponent then
        itemView:EnableComponent(EComp.GreyMask, true)
        itemView:SetCursor(EMouseCursor.Default)
      end
    end
  end
  
  logerror("【AssemblyHDQuickOperationMainView】管理warehouse对象池 InitContainerSlotViews")
  
  local function fObtainCustomWarehouseIVFromPool()
    return Module.ArmedForce.Field:ObtainWarehouseIV(Module.ArmedForce.Config.EAssemblyWarehouseIVPoolType.QuickOperation)
  end
  
  local function fFreeWarehouseIVToPool(warehouseIV)
    Module.ArmedForce.Field:FreeWarehouseIV(Module.ArmedForce.Config.EAssemblyWarehouseIVPoolType.QuickOperation, warehouseIV)
  end
  
  self._wtAssemblyBackpack = self:Wnd("WBP_AssemblyBackpack_PC", UIWidgetBase)
  self._wtMainScrollBox = self._wtAssemblyBackpack:Wnd("wtMainScrollBox", UIScrollBox)
  self._wtCHContainerView = self._wtAssemblyBackpack:Wnd("wtCHContainerView", WarehouseContainerPanel_HD)
  self._wtCHContainerView:InitContainerSlot(ESlotType.ChestHangingContainer, ESlotGroup.Preset)
  self._wtCHContainerView:GetEquipSlotView():BindPostRefreshFunc(fPostEquipItemRefresh)
  self._wtChestHangingCapacity = self._wtCHContainerView:GetCapacityText()
  self._wtChestHangingSlotView = self._wtCHContainerView:GetContainerSlotView()
  self._wtChestHangingSlotView:BindItemViewPostRefreshFunc(fPostItemRefresh1)
  self._wtChestHangingSlotView:SetCustomWarehouseIVFromPool(true, fObtainCustomWarehouseIVFromPool, fFreeWarehouseIVToPool)
  self._wtPocketContainerView = self._wtAssemblyBackpack:Wnd("wtPocketContainerView", WarehouseContainerPanel_HD)
  self._wtPocketContainerView:InitContainerSlot(ESlotType.Pocket, ESlotGroup.Preset)
  self._wtPocketCapacity = self._wtPocketContainerView:GetCapacityText()
  self._wtPocketSlotView = self._wtPocketContainerView:GetContainerSlotView()
  self._wtPocketSlotView:BindItemViewPostRefreshFunc(fPostItemRefresh1)
  self._wtPocketSlotView:SetCustomWarehouseIVFromPool(true, fObtainCustomWarehouseIVFromPool, fFreeWarehouseIVToPool)
  self._wtBagContainerView = self._wtAssemblyBackpack:Wnd("wtBagContainerView", WarehouseContainerPanel_HD)
  self._wtBagContainerView:InitContainerSlot(ESlotType.BagContainer, ESlotGroup.Preset)
  self._wtBagContainerView:GetEquipSlotView():BindPostRefreshFunc(fPostEquipItemRefresh)
  self._wtBagCapacity = self._wtBagContainerView:GetCapacityText()
  self._wtBagSlotView = self._wtBagContainerView:GetContainerSlotView()
  self._wtBagSlotView:BindItemViewPostRefreshFunc(fPostItemRefresh1)
  self._wtBagSlotView:SetCustomWarehouseIVFromPool(true, fObtainCustomWarehouseIVFromPool, fFreeWarehouseIVToPool)
  self._wtSafeBoxContainerView = self._wtAssemblyBackpack:Wnd("wtSafeBoxContainerView", WarehouseContainerPanel_HD)
  self._wtSafeBoxContainerView:InitContainerSlot(ESlotType.SafeBoxContainer, ESlotGroup.Preset)
  self._wtSafeBoxContainerView:GetEquipSlotView():BindPostRefreshFunc(fPostEquipItemRefresh)
  self._wtSafeBoxCapacity = self._wtSafeBoxContainerView:GetCapacityText()
  self._wtSafeBoxSlotView = self._wtSafeBoxContainerView:GetContainerSlotView()
  self._wtSafeBoxSlotView:SetSlotMaxPreviewSize(5, 0)
  self._wtSafeBoxSlotView:BindItemViewPostRefreshFunc(fPostItemRefresh1)
  self._wtSafeBoxSlotView:SetCustomWarehouseIVFromPool(true, fObtainCustomWarehouseIVFromPool, fFreeWarehouseIVToPool)
end

function AssemblyHDQuickOperationMainView:_ResetContainerSlotViewsContainerSlot()
  self._wtCHContainerView:InitContainerSlot(ESlotType.ChestHangingContainer, ESlotGroup.Preset)
  self._wtPocketContainerView:InitContainerSlot(ESlotType.Pocket, ESlotGroup.Preset)
  self._wtBagContainerView:InitContainerSlot(ESlotType.BagContainer, ESlotGroup.Preset)
  self._wtSafeBoxContainerView:InitContainerSlot(ESlotType.SafeBoxContainer, ESlotGroup.Preset)
end

function AssemblyHDQuickOperationMainView:_AddListeners()
  self:AddLuaEvent(Server.InventoryServer.Events.evtLocalMoveResult, self._OnLocalMoveResult, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtRemoveWeaponBullet, self._OnRemoveBulletForWeapon, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtFinishQuickOperationData, self._OnFinishQuickOperationData, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnOperationItemAddClicked, self._OnOperationItemAddClicked, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnOperationItemViewDecreaseClicked, self._OnOperationItemViewDecreaseClicked, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnOperationItemViewUpDatePropInfo, self._OnOnOperationItemViewUpDatePropInfo, self)
  self:AddLuaEvent(Server.AuctionServer.Events.evtOnCSAuctionGetSaleListBatchRes, self._RefreshConfirmBtn, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtInputSummaryListChanged, self._InternalSetInputSummary, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtBottomBarSetting, self._BottomBarSummaryListChangedByItemView, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart, self._OnGlobalItemDragStart, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnGlobalItemDrop, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtShouldUseItemOnDraggingSummary, self._OnGlobalSwapItem, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtQuickOperationDataInfoChanged, self._OnQuickOperationDataInfoChanged, self)
end

function AssemblyHDQuickOperationMainView:_InitView()
  self._wtSOLChallengeDFSizeBox:Collapsed()
  self._wtBtnConfirm:Collapsed()
  self._wtExchangeBtn:Collapsed()
  self:InitContainerItems()
  self:_RefreshContainerItems()
  self._wtMedicineScrollBox:RefreshAllItems()
  self:_RefreshCapacity()
end

function AssemblyHDQuickOperationMainView:_SetAllSlotViewOnHide()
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

function AssemblyHDQuickOperationMainView:_GetSlotView(slotType)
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

function AssemblyHDQuickOperationMainView:_GetContainerView(slotType)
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

function AssemblyHDQuickOperationMainView:SetTipsLogic(itemView, bCurOperationItem, fOnItemViewClickedRCallback)
  local function ShowCommonHoverTipsHD(bHovered)
    if bHovered then
      if itemView.item then
        if bCurOperationItem and itemView.item:IsMedicine() then
          local contents = {}
          
          local healthFeature = itemView.item:GetFeature(EFeatureType.Health)
          local drugEffectStr
          local curDurability, maxDurability = healthFeature:GetDurabilityValue()
          if healthFeature:IsArmorMedicine() then
            drugEffectStr = string.format(Module.ArmedForce.Config.Loc.DrugEffectStr[EDispensingMedicineType.Armor], curDurability, maxDurability)
          elseif healthFeature:IsDragMedicine() then
            drugEffectStr = string.format(Module.ArmedForce.Config.Loc.DrugEffectStr[EDispensingMedicineType.HP], curDurability, maxDurability)
          elseif healthFeature:IsBUFFMedicine() then
            drugEffectStr = string.format(Module.ArmedForce.Config.Loc.DrugEffectStr[EDispensingMedicineType.BUFF], curDurability, maxDurability)
          end
          table.insert(contents, {
            id = UIName2ID.Assembled_CommonMessageTips_V1,
            data = {
              textContent = itemView.item.name,
              styleRowId = "C001"
            }
          })
          table.insert(contents, {
            id = UIName2ID.Assembled_CommonMessageTips_DrugOccupancy,
            data = {
              textContent = string.format(Module.ArmedForce.Config.Loc.DrugOccupancyStr, itemView.item.width, itemView.item.length),
              item = itemView.item
            }
          })
          if drugEffectStr then
            table.insert(contents, {
              id = UIName2ID.Assembled_CommonMessageTips_V2,
              data = {textContent = drugEffectStr, styleRowId = "C002"}
            })
          end
          table.insert(contents, {
            id = UIName2ID.Assembled_CommonMessageTips_V2,
            data = {
              textContent = itemView.item.description,
              styleRowId = "C002"
            }
          })
          if not WidgetUtil.IsGamepad() then
            table.insert(contents, {
              id = UIName2ID.Assembled_CommonKeyTips_V2,
              data = {
                summaryList = {
                  {
                    actionName = itemView.item.bNeedBuy and "AssemblyQuickOperation_Remove" or "AssemblyQuickOperation_RemoveToInventory"
                  }
                }
              }
            })
          end
          Module.ArmedForce:ShowAssembledTips(contents, itemView)
        elseif bCurOperationItem and itemView.item:IsBullet() then
          local weapon = Module.ArmedForce:GetPlayerMatchWeaponByBulletId(itemView.item.id)
          local contents = QuickOperationLogic.GetBulletHoverTipsContents(weapon, itemView.item)
          if not table.isempty(contents) then
            local tipsContents = {}
            table.insert(tipsContents, {
              id = UIName2ID.Assembled_CommonMessageTips_V1,
              data = {
                textContent = itemView.item.name,
                styleRowId = "C001"
              }
            })
            for index, str in ipairs(contents) do
              table.insert(tipsContents, {
                id = UIName2ID.Assembled_CommonMessageTips_V2,
                data = {textContent = str, styleRowId = "C002"}
              })
            end
            if not WidgetUtil.IsGamepad() then
              table.insert(tipsContents, {
                id = UIName2ID.Assembled_CommonKeyTips_V2,
                data = {
                  summaryList = {
                    {
                      actionName = itemView.item.bNeedBuy and "AssemblyQuickOperation_Remove" or "AssemblyQuickOperation_RemoveToInventory"
                    }
                  }
                }
              })
            end
            Module.ArmedForce:ShowAssembledTips(tipsContents, itemView)
          end
        elseif not WidgetUtil.IsGamepad() then
          Module.ArmedForce:ShowAssembledTips({
            {
              id = UIName2ID.Assembled_CommonHDKeyTips_V1,
              data = {
                actionName = "AssemblyQuickOperation_RemoveToInventory"
              }
            }
          }, itemView)
        end
      end
    else
      Module.ArmedForce:RemoveAssembledTips(itemView)
    end
  end
  
  function itemView.OnHide(itemView)
    Module.ArmedForce:RemoveAssembledTips(itemView)
    if itemView:Super().OnHide then
      itemView:Super().OnHide(itemView)
    end
  end
  
  function itemView.OnShow(itemView)
    if itemView:Super().OnShow then
      itemView:Super().OnShow(itemView)
    end
    local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
    local bInside = UIUtil.CheckAbsolutePointInsideWidget(itemView, mousePos)
    if bInside then
      ShowCommonHoverTipsHD(true)
    else
      ShowCommonHoverTipsHD(false)
    end
  end
  
  function itemView.ShowTip(itemView)
    if itemView:IsInHideBeginState() or itemView:IsInHideState() or itemView:IsInShowBeginState() then
      return
    end
    ShowCommonHoverTipsHD(true)
  end
  
  function itemView.HideTip(itemView)
    if itemView:IsInHideBeginState() or itemView:IsInHideState() or itemView:IsInShowBeginState() then
      return
    end
    ShowCommonHoverTipsHD(false)
  end
  
  local function fOnClickCallback()
    CommonWidgetConfig.Events.evtItemSingleSelected:Invoke(itemView)
  end
  
  itemView:SetCppValue("bHandleClick", true)
  itemView:BindCustomOnClicked(fOnClickCallback)
  itemView:SetCppValue("bHandleHover", true)
  itemView:SetCppValue("bHandleClickR", true)
  
  function itemView.OnClickedR(itemView, InGeometry, InMouseEvent)
    if WidgetUtil.IsGamepad() then
      return
    end
    fOnItemViewClickedRCallback()
    ShowCommonHoverTipsHD(false)
  end
end

function AssemblyHDQuickOperationMainView:PostItemRefresh2(itemView, fOnItemViewClickedRCallback)
  if itemView.item then
    itemView:SetCustomInteractivity(true)
    itemView:SetCppValue("bHandleClickR", false)
    local healthFeature = itemView.item:GetFeature(EFeatureType.Health)
    local bulletFeature = itemView.item:GetFeature(EFeatureType.Bullet)
    local bHealthOperationItem = healthFeature and self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Medicine
    local bBulletOperationItem = bulletFeature and self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Bullet
    local bCurOperationItem = bHealthOperationItem or bBulletOperationItem
    self:SetTipsLogic(itemView, bCurOperationItem, fOnItemViewClickedRCallback)
    itemView:SetHandleDrag(true)
    itemView:SetHandleDoubleClick(false)
    if bCurOperationItem then
      itemView:EnableComponent(EComp.GreyMask, false)
      itemView:SetCursor(EMouseCursor.Hand)
      if itemView.item.bNeedBuy then
        local component = itemView:FindOrAdd(EComp.NeedBuyIcon, UIName2ID.IVShoppingCartComponent, EIVSlotPos.MaskLayer, EIVCompOrder.MaskLayerOrder)
        itemView:EnableComponent(EComp.NeedBuyIcon, true)
      else
        itemView:EnableComponent(EComp.NeedBuyIcon, false)
      end
    else
      itemView:EnableComponent(EComp.NeedBuyIcon, false)
      local maskComponent = itemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVGreyMask, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
      if maskComponent then
        itemView:EnableComponent(EComp.GreyMask, true)
        itemView:SetCursor(EMouseCursor.Default)
      end
      local component = itemView:GetComponent(EComp.TopRightIconText)
      if component and component.UINavID == UIName2ID.IVDecBtnComponent then
        itemView:EnableComponent(EComp.TopRightIconText, false)
      end
    end
  end
end

function AssemblyHDQuickOperationMainView:_OnExchangeClicked()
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

function AssemblyHDQuickOperationMainView:_GetExchangeItemDataList()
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

function AssemblyHDQuickOperationMainView:_OnBtnConfirmClicked()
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
        logerror("AssemblyHDQuickOperationMainView:OnBtnProcessClicked 耗时15秒还未处理完配子弹或者配药")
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
  end
end

function AssemblyHDQuickOperationMainView:ReleaseTimer()
  if self._processingTimerHandle then
    Timer.CancelDelay(self._processingTimerHandle)
    self._processingTimerHandle = nil
  end
end

function AssemblyHDQuickOperationMainView:_RefreshCapacity(inSlotType)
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

function AssemblyHDQuickOperationMainView:_OnQuickOperationDataInfoChanged(id)
  self:_RefreshLimitGroupInfo(id)
end

function AssemblyHDQuickOperationMainView:_RefreshExchangeBtn()
  local itemDataList, itemIdList = self:_GetExchangeItemDataList()
  if not table.isempty(itemIdList) then
    local bHasExchangeChannel = Module.Shop:CheckBatchExchangeChannel(itemIdList)
    self:_CheckExchangeChannelCallback(bHasExchangeChannel)
  else
    self._wtExchangeBtn:Collapsed()
  end
end

function AssemblyHDQuickOperationMainView:_RefreshLimitGroupInfo(id)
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
          logerror("AssemblyHDQuickOperationMainView _RefreshLimitGroupInfo limitGroupData is nil", id, arenaShopLimitType)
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

function AssemblyHDQuickOperationMainView:_ShowLimitGroupInfo(limitGrouData)
  self._wtSOLChallengeDFSizeBox:SelfHitTestInvisible()
  local weakUIIns, instanceId
  if self._limitGroupInstanceId then
    weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SOLChallengeSelectItems, self._wtSOLChallengeRoot, self._limitGroupInstanceId)
  else
    weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SOLChallengeSelectItems, self._wtSOLChallengeRoot)
    self._limitGroupInstanceId = instanceId
    WidgetUtil.BuildGroupTree(self._wtMainRoot)
  end
  if isvalid(weakUIIns) then
    local wtlimitGroupInfo = getfromweak(weakUIIns)
    if wtlimitGroupInfo and limitGrouData then
      wtlimitGroupInfo:RefreshData(limitGrouData)
    end
  end
end

function AssemblyHDQuickOperationMainView:_CheckExchangeChannelCallback(bCanExchange)
  if bCanExchange then
    self._wtExchangeBtn:SelfHitTestInvisible()
  else
    self._wtExchangeBtn:Collapsed()
  end
end

function AssemblyHDQuickOperationMainView:_RefreshConfirmBtn()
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
    self:_InitShortcuts()
  else
    self._wtBtnConfirm:Collapsed()
  end
end

function AssemblyHDQuickOperationMainView:_RefreshAllBtn()
  self:_RefreshExchangeBtn()
  self:_RefreshConfirmBtn()
end

function AssemblyHDQuickOperationMainView:_OnLocalMoveResult(moveCmd)
  self._bShowBtn = true
  self:_ReDistribute(moveCmd)
  self:_RefreshCapacity()
  self:_RefreshAllBtn()
end

function AssemblyHDQuickOperationMainView:_ReDistribute(moveCmd)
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
          if moveCmd.item.num ~= quickOperationItemData_move.buyNum + quickOperationItemData_move.moveNum or targetItem.num ~= quickOperationItemData_target.buyNum + quickOperationItemData_target.moveNum then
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
          end
        else
          logerror(string.format("AssemblyHDQuickOperationMainView:_ReDistribute 根据gid找不到数据 id = %s, moveItemGid = %s, targetItemGid = %s, itemNum = %s, targetItemNum = %s, quickOperationItemData_move = %s, quickOperationItemData_target = %s", itemId, moveItemGid, targetItemGid, moveCmd.item.num, targetItem.num, quickOperationItemData_move or "nil", quickOperationItemData_target or "nil"))
          local allItemDatas = quickOperationDataInfo:GetAllItemDatas()
          for gid, data in pairs(allItemDatas) do
            logerror(string.format("AssemblyHDQuickOperationMainView:_ReDistribute 遍历==》 key=>gid = %s, gid = %s, id = %s, buyNum = %s, moveNum = %s", gid, data.gid, data.id, data.buyNum, data.moveNum))
          end
        end
      end
    end
  end
end

function AssemblyHDQuickOperationMainView:_OnGetItemCount()
  local count = 0
  if self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Medicine then
    count = table.nums(Module.ArmedForce.Config.EAssemblyDispensingMedicineType) or 0
  elseif self._myCurSubViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    local weaponDatas = self:_GetWeaponDatas()
    count = #weaponDatas
  end
  return count
end

function AssemblyHDQuickOperationMainView:_OnProcessItemWidget(position, itemWidget)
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

function AssemblyHDQuickOperationMainView:_OnOperationItemAddClicked(type, operateItemView, specifyNum)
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

function AssemblyHDQuickOperationMainView:OnOperationItemAdd_DepositoryNum(type, itemId, specifyNum)
  local quickOperationDataInfo = ArmedForceField:GetQuickOperationDataInfo(itemId)
  if not quickOperationDataInfo then
    logerror("AssemblyHDQuickOperationMainView:OnOperationItemAdd_DepositoryNum  'quickOperationDataInfo' is nil", itemId)
    return
  end
  if not self._bCanOperate then
    return
  end
  local remainDepositoryNum = quickOperationDataInfo:GetDepositoryNum()
  local curSpecifyNum = math.min(remainDepositoryNum, specifyNum)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
  local result = self:_IncreaseItemViewProcess(type, itemId, curSpecifyNum)
  if result then
    self._bShowBtn = true
    self:_RefreshNeedBuyItemView(itemId)
    self:_RefreshCapacity()
    self:_RefreshAllBtn()
    Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(itemId)
  end
end

function AssemblyHDQuickOperationMainView:_OnLeftDecClicked(itemView)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
  local operateItem = itemView.item
  local itemId = operateItem.id
  if not operateItem or not self._bCanOperate then
    return
  end
  InventoryNavManager.bIsQuickCarry = true
  InventoryNavManager.nextTargetItem = Module.Inventory:GetNavNextTarget(operateItem)
  local decreaseNum = operateItem.num
  local result = self:_DecreaseItemProcess(operateItem, decreaseNum)
  if result then
    self._bShowBtn = true
    self:_RefreshNeedBuyItemView(itemId)
    self:_RefreshCapacity()
    self:_RefreshAllBtn()
    Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(itemId)
  end
  if result and operateItem and InventoryNavManager.bIsQuickCarry then
    InventoryNavManager.FocusByItem(InventoryNavManager.nextTargetItem)
    InventoryNavManager.bIsQuickCarry = false
    InventoryNavManager.nextTargetItem = nil
  end
end

function AssemblyHDQuickOperationMainView:_OnOperationItemViewDecreaseClicked(operateItemView)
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
      if WidgetUtil.IsGamepad() then
        return
      end
      tips = Module.ArmedForce.Config.Loc.TheItemHasNotBeenAdded
    elseif not unlockShop and not unlockAuction then
      tips = Module.ArmedForce.Config.Loc.IsLock
    elseif unlockShop and not unlockAuction then
      tips = unlockInfos.auctionInfo.unlockTips
    elseif not unlockShop and unlockAuction then
      tips = unlockInfos.shopInfo.unlockTips
    elseif tips == "" and WidgetUtil.IsGamepad() then
      return
    end
    Module.CommonTips:ShowSimpleTip(tips)
  end
end

function AssemblyHDQuickOperationMainView:_RefreshNeedBuyItemView(itemId)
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

function AssemblyHDQuickOperationMainView:_TryIncreaseProcess(type, quickOperationDataInfo, specifyNum)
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

function AssemblyHDQuickOperationMainView:_IncreaseItemViewProcess(type, itemId, specifyNum)
  local quickOperationDataInfo = ArmedForceField:GetQuickOperationDataInfo(itemId)
  if not quickOperationDataInfo then
    logerror("AssemblyHDQuickOperationMainView:_IncreaseItemProcess  'quickOperationDataInfo' is nil", itemId)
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
  if IsHD() then
    self:_RefreshSlotViewBlankItem()
  end
  return not table.isempty(slotIncreaseDataMap)
end

function AssemblyHDQuickOperationMainView:_CheckRemoveItem(operateItem)
  local presetMainContainerSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
  local targetLoc = presetMainContainerSlot:TryFindLocationForItem(operateItem)
  return targetLoc
end

function AssemblyHDQuickOperationMainView:_OnOnOperationItemViewUpDatePropInfo(oldItem, newPropInfo)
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
      if slotView._RefreshBlankItem then
        slotView:_RefreshBlankItem()
      end
    end
  end
end

function AssemblyHDQuickOperationMainView:_DecreaseItemProcess(operateItem, decreaseNum)
  if decreaseNum > operateItem.num then
    logerror("AssemblyHDQuickOperationMainView:_DecreaseItemProcess 减少的数量大于当前item的数量", operateItem.name, operateItem.id, operateItem.gid, operateItem.num, decreaseNum)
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
      if IsHD() then
        local blanklocation = slot:GetItemLocation(operateItem)
      end
      slotView:RemoveItem(operateItem)
      Server.InventoryServer:RemoveItemFromList(operateItem.gid, ESlotGroup.Preset)
      operateItem:RemoveSelf()
      if IsHD() and slotView._RefreshBlankItem then
        slotView:_RefreshBlankItem()
        if UGPUINavigationUtils.IsWidgetInFocusPath(0, self._wtMainScrollBox) or UGPUINavigationUtils.IsWidgetInFocusPath(0, self._wtSafeBoxContainerView) then
          slotView:TrySetFocusToBlankItem(blanklocation)
        end
      end
    else
      local loc
      logerror("AssemblyHDQuickOperationMainView:_DecreaseItemProcess slot is nil", bRemove, operateItem.name, operateItem.id, operateItem.gid, operateItem.num, decreaseNum)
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

local function fCheckAllItemsValidity(t)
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

local function fSplitTable(t, n)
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

function AssemblyHDQuickOperationMainView:InitContainerItems()
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if slotGroupId == ESlotGroup.OutFit then
    self:InitOutfitContainerItems()
  else
    self:InitPlayerContainerItems()
  end
end

function AssemblyHDQuickOperationMainView:InitPlayerContainerItems()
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

function AssemblyHDQuickOperationMainView:InitOutfitContainerItems()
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

function AssemblyHDQuickOperationMainView:_RefreshContainerItems()
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if slotGroupId == ESlotGroup.OutFit then
    self:_RefreshOutfitContainerItems()
  else
    self:_RefreshPlayerContainerItems()
  end
end

function AssemblyHDQuickOperationMainView:_RefreshPlayerContainerItems()
  local interval = 0.2
  local maxNum = 100
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  local allQuickOperationDataInfo = ArmedForceField:GetAllQuickOperationDataInfo()
  fCheckAllItemsValidity(self._allItems)
  local groups = fSplitTable(self._allItems, maxNum)
  if 0 < #groups then
    for i, group in ipairs(groups) do
      loginfo("AssemblyHDQuickOperationMainView:InitContainerItems Groups ======================================> group:", i)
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
        if IsHD() then
          self:_RefreshSlotViewBlankItem()
        end
      end, self)
    end
  else
    self._bCanOperate = true
  end
end

function AssemblyHDQuickOperationMainView:_RefreshOutfitContainerItems()
  local interval = 0.2
  local maxNum = 100
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  local allQuickOperationDataInfo = ArmedForceField:GetAllQuickOperationDataInfo()
  local groups = fSplitTable(self._allItems, maxNum)
  if 0 < #groups then
    for i, group in ipairs(groups) do
      loginfo("AssemblyHDQuickOperationMainView:InitContainerItems Groups ======================================> group:", i)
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

function AssemblyHDQuickOperationMainView:OnAnimFinished(anim)
  if anim == self.WBP_AssemblyStorageDefault_in then
    Module.ArmedForce.Config.evtArmedForceQuickOperationOpenFinish:Invoke()
  end
end

function AssemblyHDQuickOperationMainView:_GetWeaponDatas()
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

function AssemblyHDQuickOperationMainView:_CheckBulletToWeaponFilled(type)
  local needNum = 0
  local slot = Server.InventoryServer:GetSlot(type, ESlotGroup.Preset)
  local equipItem = slot:GetEquipItem()
  if equipItem then
    local currentBulletNum, capacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(equipItem:GetRawPropInfo())
    needNum = capacity - currentBulletNum
  end
  return needNum
end

function AssemblyHDQuickOperationMainView:_OnAddBulletToWeapon(type, quickOperationDataInfo, num, slotIncreaseDataMap)
  if 0 < num and self._bCanOperate then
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
                  logerror("AssemblyHDQuickOperationMainView:_OnAddBulletToWeapon 增加 找不到限购data，数据有问题", arenaShopLimitType, quickOperationDataInfo:GetItemId(), type)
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

function AssemblyHDQuickOperationMainView:_OnRemoveBulletForWeapon(type)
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
      loginfo("AssemblyHDQuickOperationMainView [子弹右键] 卸下到身上", result and "成功" or "失败")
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
              logwarning(string.format("AssemblyHDQuickOperationMainView [子弹右键] 还原 ==> id = %s, 原购买数 = %s, 原移动数 = %s, item数 = %s, 操作数 = %s", bulletId, originalBuyNum, originalMoveNum, item.num, operateNum))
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

function AssemblyHDQuickOperationMainView:_OnFinishQuickOperationData()
  self:_CanceProcessing()
  Module.ArmedForce.Config.evtArmedForceQuickOperationConfirmClicked:Invoke()
  Facade.UIManager:CloseUI(self)
end

function AssemblyHDQuickOperationMainView:_CanceProcessing()
  self._bProcessing = false
  self._wtBtnConfirm:SetIsEnabledStyle(true)
  self:ReleaseTimer()
end

function AssemblyHDQuickOperationMainView:RefreshAllQuickOperationDataNeedBuyItemView()
  local allQuickOperationDataInfo = Module.ArmedForce.Field:GetAllQuickOperationDataInfo()
  for id, quickOperationDataInfo in pairs(allQuickOperationDataInfo) do
    self:_RefreshNeedBuyItemView(id)
  end
end

function AssemblyHDQuickOperationMainView:_HandleInputTypeChanged(inputType)
  if not IsHD() then
    return
  end
  Module.ArmedForce:RemoveAssembledTips(self, true)
  self:_InternalSetInputSummary(self._waitInputSummaryList)
end

function AssemblyHDQuickOperationMainView:_EnableNavigation()
  if not IsHD() then
    return
  end
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
  end
  self._NavGroupRoot = WidgetUtil.RegisterNavigationGroup(self._wtMainRoot, self, "Hittest")
  if not self._wtNavGroup then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtMedicineScrollBox, self, "Hittest")
    if self._wtNavGroup then
      self._wtNavGroup:AddNavWidgetToArray(self._wtMedicineScrollBox)
      self._wtNavGroup:SetNavSelectorWidgetVisibility(true)
      self._wtNavGroup:SetScrollRecipient(self._wtMedicineScrollBox)
    end
  end
  if not self._wtNavGroupBackPack then
    self._wtNavGroupBackPack = WidgetUtil.RegisterNavigationGroup(self._wtAssemblyBackpack, self, "Hittest")
    self._wtNavGroupBackPack.OnNavGroupFocusReceivedEvent:Add(self._OnEquipWareHouseFocusReceived, self)
    if self._wtNavGroupBackPack then
      self._wtNavGroupBackPack:AddNavWidgetToArray(self._wtMainScrollBox)
      self._wtNavGroupBackPack:SetScrollRecipient(self._wtMainScrollBox)
      self._wtNavGroupBackPack:AddNavWidgetToArray(self._wtSafeBoxContainerView)
      self._wtNavGroupBackPack:SetNavSelectorWidgetVisibility(true)
      local _BackPackNavStratrgy = self._wtNavGroupBackPack:GetOwnerNavStrategy()
      if _BackPackNavStratrgy then
        _BackPackNavStratrgy:SetHitPadding(4.0)
      end
    end
  end
  WidgetUtil.BuildGroupTree(self._wtMainRoot)
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
end

function AssemblyHDQuickOperationMainView:_DisableNavigation()
  if not IsHD() then
    return
  end
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  if self._wtNavGroup or self._wtNavGroupBackPack then
    WidgetUtil.RemoveNavigationGroup(self)
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    self._wtNavGroup = nil
    self._wtNavGroupBackPack = nil
    self._waitInputSummaryList = nil
  end
  self:_RemoveShortcuts()
end

function AssemblyHDQuickOperationMainView:_DisabelHoverTipsFocus()
  if not IsHD() then
    return
  end
  local containerSlotType = {
    ESlotType.ChestHangingContainer,
    ESlotType.Pocket,
    ESlotType.BagContainer,
    ESlotType.SafeBoxContainer
  }
  for _, slotType in ipairs(containerSlotType) do
    local containerView = self:_GetContainerView(slotType)
    if containerView then
      local wtTipsCheckBox = containerView:Wnd("wtHoverBtn", UIWidgetBase)
      local checkBtn = wtTipsCheckBox:Wnd("DFCheckBox_Icon", UICheckBox)
      if checkBtn then
        checkBtn:SetCppValue("IsFocusable", false)
      end
    end
  end
end

function AssemblyHDQuickOperationMainView:_ShortcutEventOnConfirmBtnClicked()
  if self._wtBtnConfirm:IsVisible() and self._wtBtnConfirm.ButtonClick then
    self._wtBtnConfirm:ButtonClick()
  end
end

function AssemblyHDQuickOperationMainView:_ShortcutEventOnExchangeBtnClicked()
  if self._wtExchangeBtn:IsVisible() and self._wtExchangeBtn.ButtonClick then
    self._wtExchangeBtn:ButtonClick()
  end
end

function AssemblyHDQuickOperationMainView:_InitShortcuts()
  self:_RemoveShortcuts()
  self._Confirm = self:AddInputActionBinding("Assembly_QuickOperation_Confirm_Gamepad", EInputEvent.IE_Pressed, self._ShortcutEventOnConfirmBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
  self._wtBtnConfirm:SetDisplayInputActionWithLongPress(self._Confirm, self, "Assembly_QuickOperation_Confirm_Gamepad", true, nil, true)
  if self._wtExchangeBtn:IsVisible() then
    self._Exchange = self:AddInputActionBinding("Assembly_Exchange_Gamepad", EInputEvent.IE_Pressed, self._ShortcutEventOnExchangeBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
    self._wtExchangeBtn:SetDisplayInputAction("Assembly_Exchange_Gamepad", true, nil, true)
  end
  self:_InternalSetInputSummary(self._waitInputSummaryList)
end

function AssemblyHDQuickOperationMainView:_RemoveShortcuts()
  if not IsHD() then
    return
  end
  if self._Confirm then
    self:RemoveInputActionBinding(self._Confirm)
    self._Confirm = nil
  end
  if self._Exchange then
    self:RemoveInputActionBinding(self._Exchange)
    self._Exchange = nil
  end
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

function AssemblyHDQuickOperationMainView:_CarouselDetails()
end

function AssemblyHDQuickOperationMainView:_InternalSetInputSummary(inputSummaryList, itemView)
  if not IsHD() then
    return
  end
  local bHoverWarehouseItemView = itemView ~= nil
  local bHoverWarehouseItemViewIsvalid = self:_CheckItemViewCanShowSummaryList(itemView)
  self._waitInputSummaryList = inputSummaryList
  local summaryList = {}
  if not bHoverWarehouseItemView or bHoverWarehouseItemView and not table.isempty(inputSummaryList) then
    table.insert(summaryList, {
      actionName = "Assembly_Details_Gamepad",
      func = self.ShowHoverTips,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
  end
  if bHoverWarehouseItemView and bHoverWarehouseItemViewIsvalid then
    local function fRemovefunc()
      self:_OnLeftDecClicked(itemView)
    end
    
    table.insert(summaryList, {
      actionName = itemView.item.bNeedBuy and "Assembly_RemoveItemView_Gamepad" or "Assembly_RemoveItemViewToInventory_Gamepad",
      func = fRemovefunc,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
  end
  if (not bHoverWarehouseItemView or bHoverWarehouseItemViewIsvalid) and inputSummaryList then
    for _, summary in pairs(inputSummaryList) do
      table.insert(summaryList, summary)
    end
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, false)
end

function AssemblyHDQuickOperationMainView:_CheckItemViewCanShowSummaryList(itemView)
  local bcanShowSummaryList = false
  if itemView and itemView.item and itemView.item.InSlot and itemView.item.InSlot:IsContainerSlot() then
    bcanShowSummaryList = true
  end
  return bcanShowSummaryList
end

function AssemblyHDQuickOperationMainView:_BottomBarSummaryListChangedByItemView(inputSummaryList, itemView)
  self:_InternalSetInputSummary(inputSummaryList, itemView)
end

function AssemblyHDQuickOperationMainView:_RefreshSlotViewBlankItem()
  if not IsHD() then
    return
  end
  self._wtBagSlotView:_RefreshBlankItem()
  self._wtChestHangingSlotView:_RefreshBlankItem()
  self._wtPocketSlotView:_RefreshBlankItem()
  self._wtSafeBoxSlotView:_RefreshBlankItem()
end

local ContainerSlotList = {
  ESlotType.ChestHangingContainer,
  ESlotType.Pocket,
  ESlotType.BagContainer,
  ESlotType.SafeBoxContainer
}

function AssemblyHDQuickOperationMainView:ShowHoverTips()
  if not IsHD() then
    return
  end
  if self._curShowTipsIndex < 4 then
    local lastHoveTip = self:_GetContainerView(ContainerSlotList[self._curShowTipsIndex])
    if lastHoveTip and lastHoveTip.OnUnHoverTipByGamepad then
      lastHoveTip:OnUnHoverTipByGamepad()
    end
    self._curShowTipsIndex = self._curShowTipsIndex + 1
    local hoverTip = self:_GetContainerView(ContainerSlotList[self._curShowTipsIndex])
    if hoverTip and hoverTip.OnHoverTipByGamepad then
      hoverTip:OnHoverTipByGamepad()
      if self._wtMainScrollBox then
        self._wtMainScrollBox:ScrollWidgetIntoView(hoverTip, true, EDescendantScrollDestination.IntoView)
      end
    end
  elseif self._curShowTipsIndex == 4 then
    self:CloseHoverTips()
  end
end

function AssemblyHDQuickOperationMainView:CloseHoverTips()
  if not IsHD() then
    return
  end
  if self._curShowTipsIndex ~= 0 then
    local hoverTip = self:_GetContainerView(ContainerSlotList[self._curShowTipsIndex])
    if hoverTip and hoverTip.OnUnHoverTipByGamepad then
      hoverTip:OnUnHoverTipByGamepad()
    end
    self._curShowTipsIndex = 0
  end
end

function AssemblyHDQuickOperationMainView:_ExitSwapItemMode()
  if Module.CommonWidget:IsInSwapingItem() then
    Module.CommonWidget:SetGamepadSwapItem(false)
  end
  Module.Inventory.Config.Events.evtRemoveYModeBlankItemVisibility:Invoke()
  Module.Inventory.Config.Events.evtUpdateFirstRowBlankItemVisibility:Invoke(false)
  Module.Inventory.Config.Events.evtUpdateAllBlankItemVisibility:Invoke(false)
end

function AssemblyHDQuickOperationMainView:_EnableInputTypeChangedHandle(bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._onNotifyInputTypeChangedHandle then
      self._onNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
    end
  elseif self._onNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._onNotifyInputTypeChangedHandle)
    self._onNotifyInputTypeChangedHandle = nil
  end
end

function AssemblyHDQuickOperationMainView:_HandleInputTypeChanged(inputType)
  if not IsHD() then
    return
  end
  if inputType ~= EGPInputType.Gamepad then
    self:_ExitSwapItemMode()
  end
end

function AssemblyHDQuickOperationMainView:_OnGlobalSwapItem(bIsSwapItem)
  if not IsHD() then
    return
  end
  InventoryNavManager.UpdateInputSummaryOnDrag(true)
  UDFNavigationSelectorBase.SetForceHideSelectorRoot(bIsSwapItem)
end

function AssemblyHDQuickOperationMainView:_DisableDynamicNavConfig()
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
end

function AssemblyHDQuickOperationMainView:_OnGlobalItemDragStart(dragDropInfo, operation, pointerEvent)
  if IsHD() then
    InventoryNavManager.UpdateInputSummaryOnDrag(true)
    Module.CommonWidget:SetShouldTryFocusPostDrag(true)
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  end
end

function AssemblyHDQuickOperationMainView:_OnGlobalItemDrop()
  Module.CommonWidget:UnregisterAutoSnapArea(self._wtAutoSnapArea)
  local swapItem = Module.CommonWidget:GetSelectedSwapItem()
  if swapItem then
    InventoryNavManager.FocusByItem(swapItem, 0.1)
  end
  if IsHD() then
    Module.CommonWidget:SetShouldTryFocusPostDrag(false)
  end
end

function AssemblyHDQuickOperationMainView:_OnGlobalItemDragCancelled()
  Module.CommonWidget:UnregisterAutoSnapArea(self._wtAutoSnapArea)
  if IsHD() then
    Module.CommonWidget:SetShouldTryFocusPostDrag(false)
  end
end

function AssemblyHDQuickOperationMainView:_OnEquipWareHouseFocusReceived()
  self:_DisableDynamicNavConfig()
  if Module.CommonWidget:GetIsDragging() then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  else
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  end
end

function AssemblyHDQuickOperationMainView:CloseMainPanel()
  if self._bProcessing then
    logerror("AssemblyHDQuickOperationMainView:CloseMainPanel 快速配置应用中，返回失败！！！")
  else
    Facade.UIManager:CloseUI(self)
  end
end

return AssemblyHDQuickOperationMainView
