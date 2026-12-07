-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.InventoryField
-- Debug sources: @InventoryField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryField = {}

-- Original source @InventoryField.lua, lines 12-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:Ctor]
InventoryField.Ctor = function(self)
  self._curDepositId = ESlotType.MainContainer
  self._itemsSubmitPanelHandle = nil
  self._wishSortIndex = InventoryConfig.EWishSortType.TimeDesc
  self._isShowWarehouse = false
  self._isInKeyChainManagement = false
  self.missionItemArray = {}
  self._extSubPanelParam = {}
  self._warehouseDepositTabPool = ObjectPool.Create(self._CreateWarehouseDepositTabPool, self)
  self._submitPropNum = {}
  self.singleClickEquipTargetItem = nil
  self.bSingleClickEquipOrReplace = true
  self._InvSlotViewType = InventoryConfig.EInvSlotViewType.Default
  self._cachedNavStartSlot = nil
  self._cachedNavStartItemView = nil
  self._overrideX = nil
  self._overrideY = nil
  self._navTargetItem = nil
  self._mainContainerSlotView = nil
  self.scrollBoxToScrollItem = setmetatable({}, weakmeta)
  self.cachedItemViewSize = 0
end

-- Original source @InventoryField.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetCurDepositId]
InventoryField.GetCurDepositId = function(self)
  return self._curDepositId
end

-- Original source @InventoryField.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetCurDepositId]
InventoryField.SetCurDepositId = function(self, curDepositId)
  self._curDepositId = curDepositId
end

-- Original source @InventoryField.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetSubmitPanelHandle]
InventoryField.SetSubmitPanelHandle = function(self, itemsSubmitPanelHandle)
  self._itemsSubmitPanelHandle = itemsSubmitPanelHandle
end

-- Original source @InventoryField.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetSubmitPanelHandle]
InventoryField.GetSubmitPanelHandle = function(self)
  return self._itemsSubmitPanelHandle
end

-- Original source @InventoryField.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetWishSortIndex]
InventoryField.GetWishSortIndex = function(self)
  return self._wishSortIndex
end

-- Original source @InventoryField.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetWishSortIndex]
InventoryField.SetWishSortIndex = function(self, wishSortIndex)
  self._wishSortIndex = wishSortIndex
end

-- Original source @InventoryField.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetIsShowWarehouse]
InventoryField.SetIsShowWarehouse = function(self, bOpenWarehouse)
  self._isShowWarehouse = bOpenWarehouse
end

-- Original source @InventoryField.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetIsShowWarehouse]
InventoryField.GetIsShowWarehouse = function(self)
  return self._isShowWarehouse
end

-- Original source @InventoryField.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetIsInKeyChainManagement]
InventoryField.SetIsInKeyChainManagement = function(self, bInKeyChainManagement)
  self._isInKeyChainManagement = bInKeyChainManagement
end

-- Original source @InventoryField.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetIsInKeyChainManagement]
InventoryField.GetIsInKeyChainManagement = function(self)
  return self._isInKeyChainManagement
end

-- Original source @InventoryField.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:CleanMissionItemArray]
InventoryField.CleanMissionItemArray = function(self)
  self.missionItemArray = {}
end

-- Original source @InventoryField.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetMissionItemArray]
InventoryField.GetMissionItemArray = function(self)
  return self.missionItemArray
end

-- Original source @InventoryField.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetMissionItemArray]
InventoryField.SetMissionItemArray = function(self, data)
  self.missionItemArray = data
end

-- Original source @InventoryField.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetIsInExtSubPanel]
InventoryField.SetIsInExtSubPanel = function(self, bOpen)
  self._extSubPanelParam.bInExtSubPanel = bOpen
end

-- Original source @InventoryField.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetExtIndex]
InventoryField.SetExtIndex = function(self, index)
  self._extSubPanelParam.index = index
end

-- Original source @InventoryField.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetIsInExtSubPanel]
InventoryField.GetIsInExtSubPanel = function(self)
  return self._extSubPanelParam
end

-- Original source @InventoryField.lua, lines 106-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetExtSelectWindow]
InventoryField.SetExtSelectWindow = function(self, bHaveWidget, widget)
  self.bHaveWidget = bHaveWidget
  if self.bHaveWidget then
    self._extSelectWindow = widget
  end
end

-- Original source @InventoryField.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetExtSelectWindow]
InventoryField.GetExtSelectWindow = function(self)
  return self.bHaveWidget and self._extSelectWindow or nil
end

-- Original source @InventoryField.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetWHExtMode]
InventoryField.SetWHExtMode = function(self, bWHExtMode)
  self._bWHExtMode = bWHExtMode
end

-- Original source @InventoryField.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetWHExtMode]
InventoryField.GetWHExtMode = function(self)
  return self._bWHExtMode
end

-- Original source @InventoryField.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetWHExtManageMode]
InventoryField.SetWHExtManageMode = function(self, bWHExtManageMode)
  self._bWHExtManageMode = bWHExtManageMode
end

-- Original source @InventoryField.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetWHExtManageMode]
InventoryField.GetWHExtManageMode = function(self)
  return self._bWHExtManageMode
end

-- Original source @InventoryField.lua, lines 189-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:RemoveCommonHoverTipsHD]
InventoryField.RemoveCommonHoverTipsHD = function(self)
  if IsHD() and self._commonHoverTipsHandle then
    Module.CommonTips:RemoveAssembledTips(self._commonHoverTipsHandle)
    self._commonHoverTipsHandle = nil
    self._commonHoverTipsHandleCaller = nil
  end
end

-- Original source @InventoryField.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetIsInDetailPanel]
InventoryField.SetIsInDetailPanel = function(self, bInDetail)
  self.bInDetailPanel = bInDetail
end

-- Original source @InventoryField.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetOpenNewExtWindowStatus]
InventoryField.SetOpenNewExtWindowStatus = function(self, bOpen)
  self.bOpenNewExtWindow = bOpen
end

-- Original source @InventoryField.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:IsOpenNewExtWindow]
InventoryField.IsOpenNewExtWindow = function(self)
  return self.bOpenNewExtWindow
end

-- Original source @InventoryField.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetInSettingPanel]
InventoryField.SetInSettingPanel = function(self, bEnterSetting)
  self.bEnterSetting = bEnterSetting
end

-- Original source @InventoryField.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:IsEnterSetting]
InventoryField.IsEnterSetting = function(self)
  return self.bEnterSetting
end

-- Original source @InventoryField.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:_CreateWarehouseDepositTabPool]
InventoryField.CreateWarehouseDepositTabPool = function(self)
  return Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.WarehouseDepositTab)
end

-- Original source @InventoryField.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:ObtainWarehouseDepositTab]
InventoryField.ObtainWarehouseDepositTab = function(self)
  return self._warehouseDepositTabPool:Obtain()
end

-- Original source @InventoryField.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:FreeWarehouseDepositTab]
InventoryField.FreeWarehouseDepositTab = function(self, warehouseDepositTab)
  self._warehouseDepositTabPool:Free(warehouseDepositTab)
end

-- Original source @InventoryField.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:PreloadWarehouseDepositTab]
InventoryField.PreloadWarehouseDepositTab = function(self, num)
  self._warehouseDepositTabPool:Preload(num)
end

-- Original source @InventoryField.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:CleanWarehouseDepositTabPool]
InventoryField.CleanWarehouseDepositTabPool = function(self)
  self._warehouseDepositTabPool:Clean()
end

-- Original source @InventoryField.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:ResetSubmitPropNum]
InventoryField.ResetSubmitPropNum = function(self)
  self._submitPropNum = {}
end

-- Original source @InventoryField.lua, lines 247-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetSubmitPropNum]
InventoryField.SetSubmitPropNum = function(self, propId, num, bindType)
  if self._submitPropNum[propId] == nil then
    self._submitPropNum[propId] = {}
  end
  table.insert(self._submitPropNum[propId], {num = num, bind = bindType})
end

-- Original source @InventoryField.lua, lines 254-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetSubmitPropNum]
InventoryField.GetSubmitPropNum = function(self, propId, bindType)
  local needNum = 1
  if self._submitPropNum[propId] then
    for index, value in ipairs(self._submitPropNum[propId]) do
      if value.bind == bindType then
        needNum = value.num
      end
    end
  end
  return needNum
end

-- Original source @InventoryField.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetInvSlotViewType]
InventoryField.SetInvSlotViewType = function(self, inInvSlotViewType)
  self._InvSlotViewType = inInvSlotViewType
end

-- Original source @InventoryField.lua, lines 270-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetInvSlotViewType]
InventoryField.GetInvSlotViewType = function(self)
  return self._InvSlotViewType
end

-- Original source @InventoryField.lua, lines 277-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetNavStartItemview]
InventoryField.SetNavStartItemview = function(self, itemView, bUseOverride, overrideX, overrideY, overrideSlot)
  if bUseOverride then
    self._overrideX = overrideX
    self._overrideY = overrideY
    self._cachedNavStartItemView = nil
    self._cachedNavStartSlot = overrideSlot
    loginfo("yanmingjing:InventoryField:SetNavStartItemview override", overrideX, overrideY, overrideSlot)
    return
  else
    self._overrideX = nil
    self._overrideY = nil
    self._cachedNavStartSlot = nil
  end
  loginfo("yanmingjing:InventoryField:SetNavStartItemview", itemView)
  self._cachedNavStartItemView = itemView
end

-- Original source @InventoryField.lua, lines 299-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetNavStartItemview]
InventoryField.GetNavStartItemview = function(self)
  if self._cachedNavStartItemView then
    loginfo("yanmingjing:InventoryField:GetNavStartItemview", self._cachedNavStartItemView)
    return self._cachedNavStartItemView
  else
    loginfo("yanmingjing:InventoryField:GetNavStartItemview", self._overrideX, self._overrideY, self._cachedNavStartSlot)
    return nil, self._overrideX, self._overrideY, self._cachedNavStartSlot
  end
end

-- Original source @InventoryField.lua, lines 310-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetNavStartSlot]
InventoryField.GetNavStartSlot = function(self)
  return self._cachedNavStartSlot
end

-- Original source @InventoryField.lua, lines 314-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetNavTargetItem]
InventoryField.SetNavTargetItem = function(self, item)
  self._navTargetItem = item
end

-- Original source @InventoryField.lua, lines 318-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetNavTargetItem]
InventoryField.GetNavTargetItem = function(self)
  return self._navTargetItem
end

-- Original source @InventoryField.lua, lines 322-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetMainContainerSlotView]
InventoryField.SetMainContainerSlotView = function(self, slotView)
  self._mainContainerSlotView = slotView
end

-- Original source @InventoryField.lua, lines 326-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetMainContainerSlotView]
InventoryField.GetMainContainerSlotView = function(self)
  return self._mainContainerSlotView
end

-- Original source @InventoryField.lua, lines 330-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetIsYMode]
InventoryField.SetIsYMode = function(self, bNewState)
  self._IsInYMode = bNewState
end

-- Original source @InventoryField.lua, lines 334-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetIsYMode]
InventoryField.GetIsYMode = function(self)
  return self._IsInYMode
end

-- Original source @InventoryField.lua, lines 339-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:SetMultiState]
InventoryField.SetMultiState = function(self, bDrag)
  self._isDrag = bDrag
end

-- Original source @InventoryField.lua, lines 343-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryField][string:GetMultiState]
InventoryField.GetMultiState = function(self, bDrag)
  return self._isDrag
end

return InventoryField
