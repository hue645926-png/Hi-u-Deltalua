-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.CommonWidgetField
-- Debug sources: @CommonWidgetField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonWidgetField = {}

-- Original source @CommonWidgetField.lua, lines 27-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:Ctor]
CommonWidgetField.Ctor = function(self)
  self._singleSelectedItem = nil
  self._multiSelectedItems = setmetatable({}, weakmeta)
  self._bInMultiSelectedMode = false
  self._inGameSelectedItem = nil
  self._lastItemDoubleClickTimestamp = -1
  self._bInGrabMode = false
  self._curGrabItem = nil
  self._curDragingItemView = nil
  self._curDragDropInfo = nil
  self._itemOperMode = EItemOperaMode.Default
  self._bGlobalItemShowPrice = false
  self._bGlobalItemShowWeigth = false
  self._bGlobalItemShowDoubleClickHint = true
  self._bAuctionMode = false
  self._SwitchWeightMode = false
  self._weaponItemList = {}
  ULuaItemDragConfigUtil.InitDragConfig()
  local defaultMaxPointSampleNum = DFMGlobalConst.GetDepositConstNumber("DefaultItemDragSamplePoint", 5)
  local defaultDragAngle = DFMGlobalConst.GetDepositConstNumber("DefaultItemDragAngle", 40)
  local defaultFastDragAngle = DFMGlobalConst.GetDepositConstNumber("DefaultItemFastDragAngle", 50)
  local defaultFastDragThreshold = DFMGlobalConst.GetDepositConstNumber("DefaultFastDragThreshold", 20)
  if CommonWidgetField.USE_DEBUG_ANGLE then
    self._maxDragPointSampleNum = Facade.ConfigManager:GetNumber("MaxDragPointSampleNum", defaultMaxPointSampleNum)
    self._dragAngle = Facade.ConfigManager:GetNumber("DragAngle", defaultDragAngle)
    self._fastDragAngle = Facade.ConfigManager:GetNumber("FastDragAngle", defaultFastDragAngle)
    self._fastDragThreshold = Facade.ConfigManager:GetNumber("FastDragThreshold", defaultFastDragThreshold)
  else
    self._maxDragPointSampleNum = defaultMaxPointSampleNum
    self._dragAngle = defaultDragAngle
    self._fastDragAngle = defaultFastDragAngle
    self._fastDragThreshold = defaultFastDragThreshold
  end
  self._registeredDragDropViews = {}
  self._registeredAutoSnapAreas = {}
  self._registeredBtnTextNames = {}
  self._bAutoSnapEnabled = false
  self._bShowDurability = true
  self._bDebugBlankItemEnabled = false
  self.itemviewConfig = Facade.TableManager:GetTable("ItemViewConfig")
  if self.itemviewConfig then
    self:LogDataTableInfo(self.itemviewConfig)
  end
  self._itemviewStyle = CommonWidgetConfig.EIVItemViewMode.None
  self.compPosInfo = {}
  self._compPosInfo = {}
  self.bDisableHover = false
  self.allRegisteredIVs = setmetatable({}, weakmeta)
  self._warehouseIVPool = ObjectPool.Create(self._CreateWarehouseIV, self)
  self._ivCompPools = {}
  self._dragItemView = nil
  self._dragItemViewPool = ObjectPool.Create(self._CreateDragItemView, self)
  self.flagDisableOpForGuide = false
  self.bCustomDragEnterTrigger = false
  self.bUseCustomDragEnterTrigger = false
  self.itemScrollCmd = setmetatable({}, weakmeta)
  self._bIsDragging = false
  self.singleClickCmd = {}
  if IsHD() then
    self.bEnableGamepadSwapItem = false
    self.bInGamepadToFocusItemView = false
    self.SelectedSwapItem = {}
    self.WaitToFocusItem = {}
    self.CurrentHoverSlotView = {}
    self.TryToFocusItemViewCount = 0
    self.bShouldTryFocusPostDrag = false
    self.bEnableGamepadItemShortcutKey = false
    self.OpenedPopItemView = nil
    self.OpenedPopItem = nil
    self.bEnableGamepadCarryItemFromPop = false
  end
  self.curHoverItem = nil
  self.commonClickFeedBackHandle = nil
  self.commonClickFeedBackListenerHandle = nil
end

-- Original source @CommonWidgetField.lua, lines 141-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:Destroy]
CommonWidgetField.Destroy = function(self)
end

-- Original source @CommonWidgetField.lua, lines 144-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:OnClearField]
CommonWidgetField.OnClearField = function(self)
  self._registeredDragDropViews = {}
  self._weaponItemList = {}
end

-- Original source @CommonWidgetField.lua, lines 153-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:_CreateWarehouseIV]
CommonWidgetField.CreateWarehouseIV = function(self)
  loginfo("CreateWarehouseIV")
  return Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.IVWarehouseTemplate)
end

-- Original source @CommonWidgetField.lua, lines 158-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:ObtainWarehouseIV]
CommonWidgetField.ObtainWarehouseIV = function(self)
  return self._warehouseIVPool:Obtain()
end

-- Original source @CommonWidgetField.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:FreeWarehouseIV]
CommonWidgetField.FreeWarehouseIV = function(self, warehouseIV)
  self._warehouseIVPool:Free(warehouseIV)
end

-- Original source @CommonWidgetField.lua, lines 166-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:PreloadWarehouseIV]
CommonWidgetField.PreloadWarehouseIV = function(self, num, bFraming, task)
  local function fOnPreloadIVDone()
    loginfo(string.format("CommonWidgetField:PreloadWarehouseIV Preload done, num=%d, bFraming=%s", num, bFraming and "TRUE" or "FALSE"))
    
    if task then
      Module.Preload:NotifyAsyncTaskDone(task)
    end
  end

  local fullPath = UIName2ID.GetBPFullPathByID(UIName2ID.IVWarehouseTemplate)
  local asset = Facade.UIManager:TryGetLoadedResByPath(fullPath)
  loginfo(string.format("CommonWidgetField:PreloadWarehouseIV asset=%s", asset))
  if asset then
    self._warehouseIVPool:Preload(num, bFraming, fOnPreloadIVDone)
  else
    local function fOnPreloadUIAssetDone()
      self._warehouseIVPool:Preload(num, bFraming, fOnPreloadIVDone)
    end
    
    Facade.UIManager:PreloadPermanentUIAsset(UIName2ID.IVWarehouseTemplate, fOnPreloadUIAssetDone)
  end
end

-- Original source @CommonWidgetField.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:CleanWarehouseIVPool]
CommonWidgetField.CleanWarehouseIVPool = function(self)
  self._warehouseIVPool:Clean()
end

-- Original source @CommonWidgetField.lua, lines 197-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:CreateIVCompPoolIfNotExist]
CommonWidgetField.CreateIVCompPoolIfNotExist = function(self, compNavID)
  if not self._ivCompPools[compNavID] then
    local function CreateIVComp(caller)
      logwarning("[ ItemViewComp - AliveCount Debug ] CommonWidgetField:CreateIVCompPoolIfNotExist(compNavID)", caller, compNavID)
      
      return Facade.UIManager:CreateSubUIBindOwner(caller, compNavID)
    end
    
    self._ivCompPools[compNavID] = ObjectPool.Create(CreateIVComp, self)
  end
end

-- Original source @CommonWidgetField.lua, lines 207-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:ObtainIVComp]
CommonWidgetField.ObtainIVComp = function(self, compNavID)
  self:CreateIVCompPoolIfNotExist(compNavID)
  return self._ivCompPools[compNavID]:Obtain()
end

-- Original source @CommonWidgetField.lua, lines 212-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:FreeIVComp]
CommonWidgetField.FreeIVComp = function(self, IVComp, compNavID)
  self:CreateIVCompPoolIfNotExist(compNavID)
  self._ivCompPools[compNavID]:Free(IVComp)
end

-- Original source @CommonWidgetField.lua, lines 217-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:PreloadIVComp_Internal]
CommonWidgetField.PreloadIVComp_Internal = function(self, compNavID, ...)
  self:CreateIVCompPoolIfNotExist(compNavID)
  return self._ivCompPools[compNavID]:Preload(...)
end

-- Original source @CommonWidgetField.lua, lines 222-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:PreloadIVComp]
CommonWidgetField.PreloadIVComp = function(self, compNavID, num, bFraming, task)
  local function fOnPreloadIVDone()
    loginfo(string.format("CommonWidgetField:PreloadIVComp Preload done, NavID=%d, num=%d, bFraming=%s", compNavID, num, bFraming and "TRUE" or "FALSE"))
    
    if task then
      Module.Preload:NotifyAsyncTaskDone(task)
    end
  end

  local fullPath = UIName2ID.GetBPFullPathByID(compNavID)
  local asset = Facade.UIManager:TryGetLoadedResByPath(fullPath)
  loginfo(string.format("CommonWidgetField:PreloadIVComp asset=%s", asset))
  if asset then
    self:PreloadIVComp_Internal(compNavID, num, bFraming, fOnPreloadIVDone)
  else
    local function fOnPreloadUIAssetDone()
      self:PreloadIVComp_Internal(compNavID, num, bFraming, fOnPreloadIVDone)
    end
    
    Facade.UIManager:PreloadPermanentUIAsset(compNavID, fOnPreloadUIAssetDone)
  end
end

-- Original source @CommonWidgetField.lua, lines 243-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:CleanIVCompPool]
CommonWidgetField.CleanIVCompPool = function(self, compNavID)
  if self._ivCompPools[compNavID] then
    self._ivCompPools[compNavID]:Clean()
  end
end

-- Original source @CommonWidgetField.lua, lines 249-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:CleanAllIVCompPools]
CommonWidgetField.CleanAllIVCompPools = function(self)
  for _, pool in pairs(self._ivCompPools) do
    pool:Clean()
  end
end

-- Original source @CommonWidgetField.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetSimpleBtnPanelHandle]
CommonWidgetField.GetSimpleBtnPanelHandle = function(self)
  return self._simpleBtnPanel
end

-- Original source @CommonWidgetField.lua, lines 264-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetSimpleBtnPanelHandle]
CommonWidgetField.SetSimpleBtnPanelHandle = function(self, handle)
  self._simpleBtnPanel = handle
end

-- Original source @CommonWidgetField.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetCppHoverTipHandle]
CommonWidgetField.GetCppHoverTipHandle = function(self, handle)
  return self.cppCommonMessageTipHandle
end

-- Original source @CommonWidgetField.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetCppHoverTipHandle]
CommonWidgetField.SetCppHoverTipHandle = function(self, handle)
  self.cppCommonMessageTipHandle = handle
end

-- Original source @CommonWidgetField.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetSingleSelectedItem]
CommonWidgetField.GetSingleSelectedItem = function(self)
  return self._singleSelectedItem
end

-- Original source @CommonWidgetField.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetSingleSelectedItem]
CommonWidgetField.SetSingleSelectedItem = function(self, singleSelectedItem)
  self._singleSelectedItem = singleSelectedItem
end

-- Original source @CommonWidgetField.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:CheckItemSingleSelect]
CommonWidgetField.CheckItemSingleSelect = function(self, item)
  return self._singleSelectedItem == item
end

-- Original source @CommonWidgetField.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetMultiSelectedItems]
CommonWidgetField.GetMultiSelectedItems = function(self)
  return self._multiSelectedItems
end

-- Original source @CommonWidgetField.lua, lines 298-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetMultiSelectItem]
CommonWidgetField.SetMultiSelectItem = function(self, item, bSet)
  if item then
    if bSet then
      self._multiSelectedItems[item] = true
    else
      self._multiSelectedItems[item] = nil
    end
  end
end

-- Original source @CommonWidgetField.lua, lines 307-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetMultiSelectedItems]
CommonWidgetField.SetMultiSelectedItems = function(self, multiSelectedItems)
  self._multiSelectedItems = multiSelectedItems
end

-- Original source @CommonWidgetField.lua, lines 310-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:ResetMultiSelectedItem]
CommonWidgetField.ResetMultiSelectedItem = function(self)
  self._multiSelectedItems = setmetatable({}, weakmeta)
end

-- Original source @CommonWidgetField.lua, lines 314-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetInMultiSelectedMode]
CommonWidgetField.GetInMultiSelectedMode = function(self)
  return self._bInMultiSelectedMode
end

-- Original source @CommonWidgetField.lua, lines 317-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetInMultiSelectedMode]
CommonWidgetField.SetInMultiSelectedMode = function(self, bInMultiSelectedMode)
  self._bInMultiSelectedMode = bInMultiSelectedMode
  self:ResetMultiSelectedItem()
end

-- Original source @CommonWidgetField.lua, lines 328-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetInGameSelectedItem]
CommonWidgetField.GetInGameSelectedItem = function(self)
  return self._inGameSelectedItem
end

-- Original source @CommonWidgetField.lua, lines 332-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetInGameSelectedItem]
CommonWidgetField.SetInGameSelectedItem = function(self, inGameSelectedItem)
  if inGameSelectedItem then
    CommonWidgetConfig.Events.evtInGameItemSelected:Invoke(inGameSelectedItem, true)
  else
    CommonWidgetConfig.Events.evtInGameItemSelected:Invoke(self._inGameSelectedItem, false)
  end
  self._inGameSelectedItem = inGameSelectedItem
end

-- Original source @CommonWidgetField.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:CheckItemInGameSelect]
CommonWidgetField.CheckItemInGameSelect = function(self, item)
  return self._inGameSelectedItem == item
end

-- Original source @CommonWidgetField.lua, lines 350-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetItemOperMode]
CommonWidgetField.GetItemOperMode = function(self)
  return self._itemOperMode
end

-- Original source @CommonWidgetField.lua, lines 353-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetItemOperMode]
CommonWidgetField.SetItemOperMode = function(self, itemOperMode)
  Module.CommonWidget:ResetSwitchWeightMode()
  if itemOperMode == EItemOperaMode.WeigthMode or self._itemOperMode == EItemOperaMode.WeigthMode then
    self._SwitchWeightMode = true
  end
  self._itemOperMode = itemOperMode
end

-- Original source @CommonWidgetField.lua, lines 361-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:IsSwitchWeightMode]
CommonWidgetField.IsSwitchWeightMode = function(self)
  return self._SwitchWeightMode
end

-- Original source @CommonWidgetField.lua, lines 364-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:ResetSwitchWeightMode]
CommonWidgetField.ResetSwitchWeightMode = function(self)
  self._SwitchWeightMode = false
end

-- Original source @CommonWidgetField.lua, lines 368-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetGlobalItemShowPrice]
CommonWidgetField.GetGlobalItemShowPrice = function(self)
  return self._bGlobalItemShowPrice
end

-- Original source @CommonWidgetField.lua, lines 371-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetGlobalItemShowPrice]
CommonWidgetField.SetGlobalItemShowPrice = function(self, bGlobalItemShowPrice)
  if self._bGlobalItemShowPrice ~= bGlobalItemShowPrice then
    self._bGlobalItemShowPrice = bGlobalItemShowPrice
  end
end

-- Original source @CommonWidgetField.lua, lines 377-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetGlobalItemShowWeigth]
CommonWidgetField.GetGlobalItemShowWeigth = function(self)
  return self._bGlobalItemShowWeigth
end

-- Original source @CommonWidgetField.lua, lines 380-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetGlobalItemShowWeigth]
CommonWidgetField.SetGlobalItemShowWeigth = function(self, bForceShowWeight)
  if self._bGlobalItemShowWeigth ~= bForceShowWeight then
    self._bGlobalItemShowWeigth = bForceShowWeight
  end
end

-- Original source @CommonWidgetField.lua, lines 387-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetGlobalItemShowDoubleClickHint]
CommonWidgetField.GetGlobalItemShowDoubleClickHint = function(self)
  return self._bGlobalItemShowDoubleClickHint
end

-- Original source @CommonWidgetField.lua, lines 390-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetGlobalItemShowDoubleClickHint]
CommonWidgetField.SetGlobalItemShowDoubleClickHint = function(self, bGlobalItemShowDoubleClickHint)
  if self._bGlobalItemShowDoubleClickHint ~= bGlobalItemShowDoubleClickHint then
    self._bGlobalItemShowDoubleClickHint = bGlobalItemShowDoubleClickHint
  end
end

-- Original source @CommonWidgetField.lua, lines 397-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetDebugBlankItemEnabled]
CommonWidgetField.SetDebugBlankItemEnabled = function(self, bEnable)
  self._bDebugBlankItemEnabled = bEnable and true or false
end

-- Original source @CommonWidgetField.lua, lines 401-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetDebugBlankItemEnabled]
CommonWidgetField.GetDebugBlankItemEnabled = function(self)
  return self._bDebugBlankItemEnabled
end

-- Original source @CommonWidgetField.lua, lines 410-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetCurDragingItemView]
CommonWidgetField.SetCurDragingItemView = function(self, curDragingItemView)
  if curDragingItemView then
    curDragingItemView:AddAllEvent()
  elseif self._curDragingItemView then
    self._curDragingItemView:RemoveAllEvent()
    if CommonWidgetConfig.USE_DRAGITEMVIEW_POOL then
      self:FreeDragItemView(self._curDragingItemView)
    end
  end
  self._curDragingItemView = curDragingItemView
end

-- Original source @CommonWidgetField.lua, lines 422-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetCurHoverItem]
CommonWidgetField.GetCurHoverItem = function(self)
  return self.curHoverItem
end

-- Original source @CommonWidgetField.lua, lines 425-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetCurDragingItem]
CommonWidgetField.GetCurDragingItem = function(self)
  return self._curDragDropInfo and self._curDragDropInfo.item or nil
end

-- Original source @CommonWidgetField.lua, lines 430-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetCurDragDropInfo]
CommonWidgetField.GetCurDragDropInfo = function(self)
  return self._curDragDropInfo
end

-- Original source @CommonWidgetField.lua, lines 433-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetCurDragDropInfo]
CommonWidgetField.SetCurDragDropInfo = function(self, curDragDropInfo)
  self._curDragDropInfo = curDragDropInfo
end

-- Original source @CommonWidgetField.lua, lines 437-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetIsDragging]
CommonWidgetField.SetIsDragging = function(self, bIsDragging)
  self._bIsDragging = bIsDragging
end

-- Original source @CommonWidgetField.lua, lines 441-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetIsDragging]
CommonWidgetField.GetIsDragging = function(self)
  return self._bIsDragging
end

-- Original source @CommonWidgetField.lua, lines 446-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetOrCreateDragItemView]
CommonWidgetField.GetOrCreateDragItemView = function(self)
  if self._curDragingItemView then
    return self._curDragingItemView
  end
  if CommonWidgetConfig.USE_DRAGITEMVIEW_POOL then
    local dragItemView = self:ObtainDragItemView()
    self:SetCurDragingItemView(dragItemView)
    return dragItemView
  end
  if self._dragItemView and not hasdestroy(self._dragItemView) then
    self:SetCurDragingItemView(self._dragItemView)
    return self._dragItemView
  end
  self._dragItemView = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.DragItemPreview)
  self._dragItemView:AddSluaRef()
  self:SetCurDragingItemView(self._dragItemView)
  return self._dragItemView
end

-- Original source @CommonWidgetField.lua, lines 465-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:ClearDragItemView]
CommonWidgetField.ClearDragItemView = function(self)
  if CommonWidgetConfig.USE_DRAGITEMVIEW_POOL then
    self:SetCurDragingItemView(nil)
    self:CleanDragItemView()
    return
  end
  if self._dragItemView then
    self._dragItemView:RemoveSluaRef()
    local tipUI = self._dragItemView:GetTipsUI()
    if tipUI then
      tipUI:RemoveSluaRef()
    end
  end
  self._dragItemView = nil
  self:SetCurDragingItemView(nil)
end

-- Original source @CommonWidgetField.lua, lines 482-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:_CreateDragItemView]
CommonWidgetField.CreateDragItemView = function(self)
  loginfo("CreateDragItemView")
  return Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.DragItemPreview)
end

-- Original source @CommonWidgetField.lua, lines 487-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:ObtainDragItemView]
CommonWidgetField.ObtainDragItemView = function(self)
  local dragItemView = self._dragItemViewPool:Obtain()
  dragItemView:AddSluaRef()
  return dragItemView
end

-- Original source @CommonWidgetField.lua, lines 493-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:FreeDragItemView]
CommonWidgetField.FreeDragItemView = function(self, dragItemView)
  dragItemView:RemoveSluaRef()
  self._dragItemViewPool:Free(dragItemView)
end

-- Original source @CommonWidgetField.lua, lines 498-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:CleanDragItemView]
CommonWidgetField.CleanDragItemView = function(self)
  self._dragItemViewPool:Clean()
end

-- Original source @CommonWidgetField.lua, lines 503-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetCurGrabItem]
CommonWidgetField.GetCurGrabItem = function(self)
  return self._curGrabItem
end

-- Original source @CommonWidgetField.lua, lines 506-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetCurGrabItem]
CommonWidgetField.SetCurGrabItem = function(self, curGragItem)
  self._curGrabItem = curGragItem
  CommonWidgetConfig.Events.evtItemGrabbed:Invoke(curGragItem)
end

-- Original source @CommonWidgetField.lua, lines 511-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetInGrabMode]
CommonWidgetField.GetInGrabMode = function(self)
  return self._bInGrabMode
end

-- Original source @CommonWidgetField.lua, lines 514-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetInGrabMode]
CommonWidgetField.SetInGrabMode = function(self, bInGrabMode)
  self._bInGrabMode = bInGrabMode
end

-- Original source @CommonWidgetField.lua, lines 518-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetRegisteredDragDropViews]
CommonWidgetField.GetRegisteredDragDropViews = function(self)
  return self._registeredDragDropViews
end

-- Original source @CommonWidgetField.lua, lines 521-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetRegisteredDragDropViews]
CommonWidgetField.SetRegisteredDragDropViews = function(self, registeredDragDropViews)
  self._registeredDragDropViews = registeredDragDropViews
end

-- Original source @CommonWidgetField.lua, lines 524-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:AddRegisteredDragDropView]
CommonWidgetField.AddRegisteredDragDropView = function(self, view)
  if not self._registeredDragDropViews[view] then
    self._registeredDragDropViews[view] = true
    return true
  end
  return false
end

-- Original source @CommonWidgetField.lua, lines 533-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:RemoveRegisteredDragDropView]
CommonWidgetField.RemoveRegisteredDragDropView = function(self, view)
  self._registeredDragDropViews[view] = nil
end

-- Original source @CommonWidgetField.lua, lines 538-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetRegisteredAutoSnapAreas]
CommonWidgetField.GetRegisteredAutoSnapAreas = function(self)
  return self._registeredAutoSnapAreas
end

-- Original source @CommonWidgetField.lua, lines 541-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetRegisteredAutoSnapAreas]
CommonWidgetField.SetRegisteredAutoSnapAreas = function(self, registeredAutoSnapAreas)
  self._registeredAutoSnapAreas = registeredAutoSnapAreas
end

-- Original source @CommonWidgetField.lua, lines 545-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetRegisteredBtnTextNames]
CommonWidgetField.GetRegisteredBtnTextNames = function(self)
  return self._registeredBtnTextNames
end

-- Original source @CommonWidgetField.lua, lines 549-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetRegisteredBtnIconNames]
CommonWidgetField.GetRegisteredBtnIconNames = function(self)
  return self._registeredBtnIconNames
end

-- Original source @CommonWidgetField.lua, lines 553-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetRegisteredBtnTextNames]
CommonWidgetField.SetRegisteredBtnTextNames = function(self, registeredBtnTextNames, btnRightIconList)
  self._registeredBtnTextNames = registeredBtnTextNames
  self._registeredBtnIconNames = btnRightIconList
end

-- Original source @CommonWidgetField.lua, lines 558-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:AddRegisteredAutoSnapArea]
CommonWidgetField.AddRegisteredAutoSnapArea = function(self, area)
  table.insert(self._registeredAutoSnapAreas, area)
end

-- Original source @CommonWidgetField.lua, lines 561-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:RemoveRegisteredAutoSnapArea]
CommonWidgetField.RemoveRegisteredAutoSnapArea = function(self, area)
  table.removebyvalue(self._registeredAutoSnapAreas, area)
end

-- Original source @CommonWidgetField.lua, lines 565-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetAutoSnapEnabled]
CommonWidgetField.GetAutoSnapEnabled = function(self)
  return self._bAutoSnapEnabled
end

-- Original source @CommonWidgetField.lua, lines 568-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetAutoSnapEnabled]
CommonWidgetField.SetAutoSnapEnabled = function(self, bAutoSnapEnabled)
  self._bAutoSnapEnabled = bAutoSnapEnabled
end

-- Original source @CommonWidgetField.lua, lines 575-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetMaxDragPointSampleNum]
CommonWidgetField.GetMaxDragPointSampleNum = function(self)
  return self._maxDragPointSampleNum
end

-- Original source @CommonWidgetField.lua, lines 578-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetMaxDragPointSampleNum]
CommonWidgetField.SetMaxDragPointSampleNum = function(self, maxDragPointSampleNum)
  self._maxDragPointSampleNum = maxDragPointSampleNum
  Facade.ConfigManager:SetNumber("MaxDragPointSampleNum", maxDragPointSampleNum)
  Module.CommonWidget.Config.Events.evtDragConfigChanged:Invoke()
end

-- Original source @CommonWidgetField.lua, lines 585-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetDragAngle]
CommonWidgetField.GetDragAngle = function(self)
  return self._dragAngle
end

-- Original source @CommonWidgetField.lua, lines 588-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetDragAngle]
CommonWidgetField.SetDragAngle = function(self, dragAngle)
  self._dragAngle = dragAngle
  Facade.ConfigManager:SetNumber("DragAngle", dragAngle)
  Module.CommonWidget.Config.Events.evtDragConfigChanged:Invoke()
end

-- Original source @CommonWidgetField.lua, lines 595-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetFastDragAngle]
CommonWidgetField.GetFastDragAngle = function(self)
  return self._fastDragAngle
end

-- Original source @CommonWidgetField.lua, lines 598-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetFastDragAngle]
CommonWidgetField.SetFastDragAngle = function(self, fastDragAngle)
  self._fastDragAngle = fastDragAngle
  Facade.ConfigManager:SetNumber("FastDragAngle", fastDragAngle)
  Module.CommonWidget.Config.Events.evtDragConfigChanged:Invoke()
end

-- Original source @CommonWidgetField.lua, lines 605-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetFastDragThreshold]
CommonWidgetField.GetFastDragThreshold = function(self)
  return self._fastDragThreshold
end

-- Original source @CommonWidgetField.lua, lines 608-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetFastDragThreshold]
CommonWidgetField.SetFastDragThreshold = function(self, fastDragThreshold)
  self._fastDragThreshold = fastDragThreshold
  Facade.ConfigManager:SetNumber("FastDragThreshold", fastDragThreshold)
  Module.CommonWidget.Config.Events.evtDragConfigChanged:Invoke()
end

-- Original source @CommonWidgetField.lua, lines 618-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetLastItemDoubleClickTimestamp]
CommonWidgetField.GetLastItemDoubleClickTimestamp = function(self)
  return self._lastItemDoubleClickTimestamp
end

-- Original source @CommonWidgetField.lua, lines 621-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetLastItemDoubleClickTimestamp]
CommonWidgetField.SetLastItemDoubleClickTimestamp = function(self, lastItemDoubleClickTimestamp)
  self._lastItemDoubleClickTimestamp = lastItemDoubleClickTimestamp
end

-- Original source @CommonWidgetField.lua, lines 625-627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetItemViewStyle]
CommonWidgetField.GetItemViewStyle = function(self)
  return self._itemviewStyle
end

-- Original source @CommonWidgetField.lua, lines 628-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetItemViewStyle]
CommonWidgetField.SetItemViewStyle = function(self, itemviewStyle)
  self._itemviewStyle = itemviewStyle
end

-- Original source @CommonWidgetField.lua, lines 632-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetAuctionMode]
CommonWidgetField.SetAuctionMode = function(self, bInAuctionMode)
  self._bAuctionMode = bInAuctionMode
end

-- Original source @CommonWidgetField.lua, lines 636-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:IsAuctionMode]
CommonWidgetField.IsAuctionMode = function(self)
  return self._bAuctionMode
end

-- Original source @CommonWidgetField.lua, lines 640-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetOffsetConfigData]
CommonWidgetField.GetOffsetConfigData = function(self, style, container)
  if self._styleByOffset and self._container and self._styleByOffset == style and self._container == container then
    return self.offset
  else
    if container == 1 then
      self.offset = self.itemviewConfig[style].LargeContainerPadding
    elseif container == 2 then
      self.offset = self.itemviewConfig[style].SmallContainerPadding
    else
      self.offset = self.itemviewConfig[style].SpecialContainerPadding
    end
    self._styleByOffset = style
    self._container = container
    return self.offset
  end
end

-- Original source @CommonWidgetField.lua, lines 658-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetCompPositionInfo]
CommonWidgetField.GetCompPositionInfo = function(self, style)
  if self._styleByPos and self._styleByPos == style then
  else
    self._styleByPos = style
    if self.itemviewConfig[style] and self.itemviewConfig[style].CompPositionInfo then
      for _, info in ipairs(self.itemviewConfig[style].CompPositionInfo) do
        self.compPosInfo[info.PositionInfo] = info
      end
    end
  end
  return self.compPosInfo
end

-- Original source @CommonWidgetField.lua, lines 672-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:_GetCompPositionInfo]
CommonWidgetField.GetCompPositionInfo__L672_684 = function(self, style)
  if self._styleByPos and self._styleByPos == style then
  else
    self._styleByPos = style
    if self.itemviewData[tostring(style)] and self.itemviewData[tostring(style)].CompPositionInfo then
      for _, info in ipairs(self.itemviewData[tostring(style)].CompPositionInfo) do
        self._compPosInfo[info.PositionInfo] = info
      end
    end
  end
  return self._compPosInfo
end

-- Original source @CommonWidgetField.lua, lines 686-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:AddWeaponItem]
CommonWidgetField.AddWeaponItem = function(self, baseWeaponId, weaponItem)
  self._weaponItemList[baseWeaponId] = weaponItem
end

-- Original source @CommonWidgetField.lua, lines 690-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetWeaponItem]
CommonWidgetField.GetWeaponItem = function(self, baseWeaponId)
  return self._weaponItemList[baseWeaponId]
end

-- Original source @CommonWidgetField.lua, lines 699-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetVideoConfigData]
CommonWidgetField.GetVideoConfigData = function(self, rowName)
  local videoConfig = Facade.TableManager:GetTable("MediaResTable")
  if not videoConfig then
    logerror("[CommonWidgetField][GetVideoConfigData]", "MediaResTable Load Failed!!!")
    return nil
  end
  local configRow = videoConfig[rowName]
  if not configRow then
    logerror("[CommonWidgetField][GetVideoConfigData]", "Find Config Failed!", rowName)
    return nil
  end
  if #configRow.MediaResList == 0 then
    logerror("[CommonWidgetField][GetVideoConfigData]", "Config Media Is Empty!")
    return nil
  end
  return configRow
end

-- Original source @CommonWidgetField.lua, lines 727-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:SetMediaCDNMappings]
CommonWidgetField.SetMediaCDNMappings = function(self, mappings)
  if not self._mediaCDNMappings then
    self._mediaCDNMappings = {}
  end
  for _, info in ipairs(mappings) do
    if info.EncryptedName and info.EncryptedName ~= "" then
      self._mediaCDNMappings[info.EncryptedName] = info.CDNPath or ""
    end
  end
end

-- Original source @CommonWidgetField.lua, lines 741-746.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:GetMediaCDNPath]
CommonWidgetField.GetMediaCDNPath = function(self, encryptedName)
  if self._mediaCDNMappings and self._mediaCDNMappings[encryptedName] then
    return self._mediaCDNMappings[encryptedName]
  end
  return encryptedName
end

-- Original source @CommonWidgetField.lua, lines 751-788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.CommonWidgetField][string:LogDataTableInfo]
CommonWidgetField.LogDataTableInfo = function(self, itemviewConfigTable)
  self.itemviewData = {}
  if itemviewConfigTable then
    for row, config in pairs(itemviewConfigTable) do
      declare_if_nil(self.itemviewData, row, {})
      if config and config.CompPositionInfo then
        declare_if_nil(self.itemviewData[row], "CompPositionInfo", {})
        for key, info in ipairs(config.CompPositionInfo) do
          self.itemviewData[row].CompPositionInfo[key] = {
            Anchors = {
              Minimum = {},
              Maximum = {}
            },
            Offset = {},
            Alignment = {}
          }
          self.itemviewData[row].CompPositionInfo[key].PositionInfo = info.PositionInfo
          self.itemviewData[row].CompPositionInfo[key].Anchors.Minimum.X = info.Anchors.Minimum.X
          self.itemviewData[row].CompPositionInfo[key].Anchors.Minimum.Y = info.Anchors.Minimum.Y
          self.itemviewData[row].CompPositionInfo[key].Anchors.Maximum.X = info.Anchors.Maximum.X
          self.itemviewData[row].CompPositionInfo[key].Anchors.Maximum.Y = info.Anchors.Maximum.Y
          self.itemviewData[row].CompPositionInfo[key].Offset.Left = info.Offset.Left
          self.itemviewData[row].CompPositionInfo[key].Offset.Top = info.Offset.Top
          self.itemviewData[row].CompPositionInfo[key].Offset.Right = info.Offset.Right
          self.itemviewData[row].CompPositionInfo[key].Offset.Bottom = info.Offset.Bottom
          self.itemviewData[row].CompPositionInfo[key].Alignment.X = info.Alignment.X
          self.itemviewData[row].CompPositionInfo[key].Alignment.Y = info.Alignment.Y
        end
      end
    end
  else
    logerror("itemviewConfigInfo no exist")
  end
end

return CommonWidgetField
