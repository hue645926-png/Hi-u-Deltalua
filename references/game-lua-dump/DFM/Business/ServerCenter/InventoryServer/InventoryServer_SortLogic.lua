-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer
-- Debug sources: @InventoryServer_SortLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer = {}

-- Original source @InventoryServer_SortLogic.lua, lines 28-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoSortSlots]
InventoryServer.DoSortSlots = function(self, slottypes, fResCallback, forceExtFirstCls, bShowTip)
  bShowTip = setdefault(bShowTip, true)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    loginfo("InventoryServer.DoSortSlots")
    
    local function fOnCSDepositSortPositionRes(res)
      local capacityChanges = {}
      if res.result ~= 0 then
        loginfo("fOnCSDepositSortPositionRes")
        if bShowTip then
          Server.InventoryServer.Events.evtArrangeFaild:Invoke()
        end
      else
        if bShowTip then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SortSlotSuccess)
        end
        local allDepositIds = Server.InventoryServer:GetAllDepositIds()
        for _, id in ipairs(allDepositIds) do
          local slot = Server.InventoryServer:GetSlot(id)
          capacityChanges[id] = slot:GetItemsNum()
        end
        self:ProcessPbDataChange(res.changes, false)
        for _, id in ipairs(allDepositIds) do
          local slot = Server.InventoryServer:GetSlot(id)
          capacityChanges[id] = slot:GetItemsNum() - capacityChanges[id]
        end
        self:LocalSetHasSort(true)
      end
      self.Events.evtPostSortMultiPos:Invoke(res, capacityChanges)
      if fResCallback then
        fResCallback(res)
      end
    end
    
    local req
    if ItemOperaTool.CheckRunSolChallengeMode() then
      req = pb.CSRollDepositSortMultiplePosReq:New()
    else
      req = pb.CSDepositSortMultiplePosReq:New()
    end
    req.pos_id = slottypes
    if forceExtFirstCls then
      req.spec_extension_first_class = forceExtFirstCls
    end
    req:Request(fOnCSDepositSortPositionRes, {bShowErrTip = false})
  else
  end
end

-- Original source @InventoryServer_SortLogic.lua, lines 91-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoChangeSortConfig]
InventoryServer.DoChangeSortConfig = function(self)
  if not next(self._sortClassOrder) or not next(self._extensionFirstClass) then
    return
  end
  local req
  if ItemOperaTool.CheckRunSolChallengeMode() then
    req = pb.CSRollDepositSetCommonConfigReq:New()
  else
    req = pb.CSDepositSetCommonConfigReq:New()
  end
  local config = pb.DepositSortConfig:New()
  config.sort_style = self._sortStyle
  config.sort_class_order = self._sortClassOrder
  config.extension_first_class = self._extensionFirstClass
  config.sort_every_enter = self._sortEveryEnter
  req.sort_config = config
  req.extension_pos_order = self:GetExtOrder()

  local function fOnSortConfigChanged(res)
    if res.result == 0 and self._localExtOrderChanged then
      self.Events.evtNotifyExtOrderChanged:Invoke()
      self._localExtOrderChanged = false
    else
    end
  end

  req:Request(fOnSortConfigChanged, {bEnableHighFrequency = true})
end

-- Original source @InventoryServer_SortLogic.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetSortStype]
InventoryServer.GetSortStype = function(self)
  return self._sortStyle
end

-- Original source @InventoryServer_SortLogic.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:LocalChangeSortStyle]
InventoryServer.LocalChangeSortStyle = function(self, style)
  self._sortStyle = style
end

-- Original source @InventoryServer_SortLogic.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetSortClsOrder]
InventoryServer.GetSortClsOrder = function(self)
  return self._sortClassOrder
end

-- Original source @InventoryServer_SortLogic.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:LocalChangeSortOrder]
InventoryServer.LocalChangeSortOrder = function(self, newOrders)
  self._sortClassOrder = newOrders
end

-- Original source @InventoryServer_SortLogic.lua, lines 142-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:LocalSwapSortOrder]
InventoryServer.LocalSwapSortOrder = function(self, index1, index2)
  local num = #self._sortClassOrder
  if index1 <= 0 or index1 > num then
    return false
  end
  if index2 <= 0 or index2 > num then
    return false
  end
  local value1 = self._sortClassOrder[index1]
  local value2 = self._sortClassOrder[index2]
  self._sortClassOrder[index1] = value2
  self._sortClassOrder[index2] = value1
  return true
end

-- Original source @InventoryServer_SortLogic.lua, lines 158-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ShiftSwapSortOrder]
InventoryServer.ShiftSwapSortOrder = function(self, lastPos, newPos)
  local value = self._sortClassOrder[lastPos]
  table.remove(self._sortClassOrder, lastPos)
  table.insert(self._sortClassOrder, newPos, value)
end

-- Original source @InventoryServer_SortLogic.lua, lines 168-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetExtensionFirstType]
InventoryServer.GetExtensionFirstType = function(self)
  return self._extensionFirstClass
end

-- Original source @InventoryServer_SortLogic.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:LocalChangeExtensionFirstType]
InventoryServer.LocalChangeExtensionFirstType = function(self, newFirstClasses)
  self._extensionFirstClass = newFirstClasses
end

-- Original source @InventoryServer_SortLogic.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckIsExtenstionFirstType]
InventoryServer.CheckIsExtenstionFirstType = function(self, cls)
  return table.contains(self._extensionFirstClass, cls)
end

-- Original source @InventoryServer_SortLogic.lua, lines 180-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:LocalAddExtensionFirstType]
InventoryServer.LocalAddExtensionFirstType = function(self, addType)
  if not table.contains(self._extensionFirstClass) then
    table.insert(self._extensionFirstClass, addType)
  end
end

-- Original source @InventoryServer_SortLogic.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:LocalRemoveExtensionFirstType]
InventoryServer.LocalRemoveExtensionFirstType = function(self, removeType)
  table.removebyvalue(self._extensionFirstClass, removeType)
end

-- Original source @InventoryServer_SortLogic.lua, lines 190-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetExtOrder]
InventoryServer.GetExtOrder = function(self)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    return self._rollExtOrder or {}
  end
  return self._extOrder
end

-- Original source @InventoryServer_SortLogic.lua, lines 197-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:SetExtOrder]
InventoryServer.SetExtOrder = function(self, newExtOrder)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    self._rollExtOrder = newExtOrder
  else
    self._extOrder = newExtOrder
  end
  self._localExtOrderChanged = true
end

-- Original source @InventoryServer_SortLogic.lua, lines 207-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ShiftExtOrder]
InventoryServer.ShiftExtOrder = function(self, lastPos, newPos)
  local order = self:GetExtOrder()
  local value = order[lastPos]
  table.remove(order, lastPos)
  table.insert(order, newPos, value)
  self._localExtOrderChanged = true
end

-- Original source @InventoryServer_SortLogic.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetHasSort]
InventoryServer.GetHasSort = function(self)
  return self._hasSort
end

-- Original source @InventoryServer_SortLogic.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:LocalSetHasSort]
InventoryServer.LocalSetHasSort = function(self, bHasSort)
  self._hasSort = bHasSort
end

-- Original source @InventoryServer_SortLogic.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetSortEveryEnter]
InventoryServer.GetSortEveryEnter = function(self)
  return self._sortEveryEnter
end

-- Original source @InventoryServer_SortLogic.lua, lines 232-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:LocalSetSortEveryEnter]
InventoryServer.LocalSetSortEveryEnter = function(self, bSortEveryEnter)
  self._sortEveryEnter = bSortEveryEnter
end

-- Original source @InventoryServer_SortLogic.lua, lines 243-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_InitSortConfig]
InventoryServer.InitSortConfig = function(self, pbConfig)
  self._sortStyle = pbConfig.sort_style
  self._sortClassOrder = pbConfig.sort_class_order
  self._extensionFirstClass = pbConfig.extension_first_class
  self._hasSort = pbConfig.has_sorted
  self._sortEveryEnter = pbConfig.sort_every_enter
end

return InventoryServer
