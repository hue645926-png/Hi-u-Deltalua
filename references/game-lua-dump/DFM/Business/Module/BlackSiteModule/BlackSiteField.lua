-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BlackSiteModule.BlackSiteField
-- Debug sources: @BlackSiteField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BlackSiteField = {}

-- Original source @BlackSiteField.lua, lines 13-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:Ctor]
BlackSiteField.Ctor = function(self)
  self._curWeeks = nil
  self._curTabIdx = BlackSiteDefine.EBlackSiteEntranceType.Construct
  self._itemBase = {}
  self._productionLine = {}
  self._allProduceList = {}
  self._itemUsageAndSourceList = {}
  self._lastSelection = {}
  self._lastCollectFormulaTimestamp = 0
  self._lastFocusWidget = nil
  self._lastProduceFocusWidget = nil
  self._isEnteringCollectionRoom = nil
  self._btnCDFinishList = {}
  self._deviceOpenCacheList = {}
  self._mainPanelForceShowTabIdx = nil
  self._blackSiteOnlyProductIDList = nil
  self._isBlackSiteOnlyProductList = nil
end

-- Original source @BlackSiteField.lua, lines 32-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:ResetCache]
BlackSiteField.ResetCache = function(self)
  self._curWeeks = nil
  self._itemBase = {}
  self._productionLine = {}
  self._allProduceList = {}
  self._itemUsageAndSourceList = {}
  self._lastSelection = {}
  self._lastFocusWidget = nil
  self._lastProduceFocusWidget = nil
  self._isEnteringCollectionRoom = nil
  self._btnCDFinishList = {}
  self._deviceOpenCacheList = {}
  self._blackSiteOnlyProductIDList = nil
  self._isBlackSiteOnlyProductList = nil
  logerror("BlackSiteField:ResetCache()")
end

-- Original source @BlackSiteField.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetItemBase]
BlackSiteField.GetItemBase = function(self, id, num)
  return self._itemBase[id] and (num and self._itemBase[id]:ClientSetNum(num) or self._itemBase[id]) or self:CacheItemBase(id, num)
end

-- Original source @BlackSiteField.lua, lines 53-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:CacheItemBase]
BlackSiteField.CacheItemBase = function(self, id, num)
  self._itemBase[id] = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(id, num)
  if not self._itemBase[id] then
    self._itemBase[id] = ItemBase:NewIns(id, num)
  end
  return self._itemBase[id]
end

-- Original source @BlackSiteField.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetAllProduceList]
BlackSiteField.GetAllProduceList = function(self, data)
  return self._allProduceList[data.Id] or self:CacheAllProduceList(data)
end

-- Original source @BlackSiteField.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:CacheAllProduceList]
BlackSiteField.CacheAllProduceList = function(self, data)
  self._allProduceList[data.Id] = self:GetProductionLine(data)
  return self._allProduceList[data.Id]
end

-- Original source @BlackSiteField.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:ClearAllProduceList]
BlackSiteField.ClearAllProduceList = function(self)
  self._allProduceList = {}
end

-- Original source @BlackSiteField.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetProductionLine]
BlackSiteField.GetProductionLine = function(self, data)
  return self._productionLine[data.Id] and self._productionLine[data.Id]:UpdateData(data) or self:CacheProductionLine(data)
end

-- Original source @BlackSiteField.lua, lines 80-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:CacheProductionLine]
BlackSiteField.CacheProductionLine = function(self, data)
  self._productionLine[data.Id] = BlackSiteProductionLine:NewIns(data)
  local productList = self._productionLine[data.Id]:GetProductList()
  if productList and productList[1] and productList[1].Id then
    self._itemBase[productList[1].Id] = self:GetItemBase(productList[1].Id)
  end
  return self._productionLine[data.Id]
end

-- Original source @BlackSiteField.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:SetLastSelection]
BlackSiteField.SetLastSelection = function(self, deviceId, formulaId)
  self._lastSelection[deviceId] = formulaId
end

-- Original source @BlackSiteField.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetLastSelection]
BlackSiteField.GetLastSelection = function(self, deviceId)
  return self._lastSelection[deviceId]
end

-- Original source @BlackSiteField.lua, lines 101-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetItemUsageAndSourceList]
BlackSiteField.GetItemUsageAndSourceList = function(self, itemId)
  if not itemId then
    logerror("azhengzheng:Get item usage and source list error,item ID is nil")
    local errorRes = {}
    errorRes.UsageList = {}
    errorRes.SourceList = {}
    return errorRes
  end
  return self._itemUsageAndSourceList[itemId] or self:CacheItemUsageAndSourceList(itemId)
end

-- Original source @BlackSiteField.lua, lines 113-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:CacheItemUsageAndSourceList]
BlackSiteField.CacheItemUsageAndSourceList = function(self, itemId)
  self._itemUsageAndSourceList[itemId] = {}
  self._itemUsageAndSourceList[itemId].UsageList = {}
  self._itemUsageAndSourceList[itemId].SourceList = {}
  local itemName = self:GetItemBase(itemId).name
  local allDeviceData = Server.BlackSiteServer:GetAllDeviceData()
  for _, deviceData in pairs(allDeviceData) do
    if deviceData:GetCanProduce() then
      local replacedIDList = {}
      local unlockFormulaIDList = {}
      local deviceName = deviceData:GetName()
      local produceList = deviceData:GetProduceList()
      for _, produce in pairs(produceList) do
        replacedIDList[produce:GetReplacedId()] = true
      end
      for _, produce in pairs(produceList) do
        local formulaId = produce:GetFormulaId()
        unlockFormulaIDList[formulaId] = true
        if not replacedIDList[formulaId] and produce:CheckWithinTheTimeFrame() then
          local level = produce:GetLevel()
          local productList = produce:GetProductList()
          local materialList = produce:GetMaterialList()
          local isMaterialEnough = produce:IsMaterialEnough()
          for _, product in pairs(productList) do
            if itemId == product.Id then
              local sourceInfo = {}
              sourceInfo[formulaId] = {}
              sourceInfo[formulaId].name = itemName
              sourceInfo[formulaId].bEnough = isMaterialEnough
              sourceInfo[formulaId].bUnlock = true
              sourceInfo[formulaId].deviceName = deviceName
              sourceInfo[formulaId].Level = level
              sourceInfo[formulaId].materialList = {}
              for _, material in pairs(materialList) do
                table.insert(sourceInfo[formulaId].materialList, {
                  itemId = material.Id
                })
              end
              table.insert(self._itemUsageAndSourceList[itemId].SourceList, sourceInfo)
              break
            end
          end
          for _, material in pairs(materialList) do
            if itemId == material.Id then
              local usageInfo = {}
              usageInfo[formulaId] = {}
              usageInfo[formulaId].name = self:GetItemBase(productList[1].Id).name
              usageInfo[formulaId].bEnough = isMaterialEnough
              usageInfo[formulaId].bUnlock = true
              usageInfo[formulaId].deviceName = deviceName
              usageInfo[formulaId].Level = level
              usageInfo[formulaId].useMaterialList = {}
              for _, item in pairs(materialList) do
                table.insert(usageInfo[formulaId].useMaterialList, {
                  itemId = item.Id
                })
              end
              table.insert(self._itemUsageAndSourceList[itemId].UsageList, usageInfo)
              break
            end
          end
        end
      end
      if not deviceData:IsMaxLevel() then
        local maxLevelProduceList = deviceData:GetMaxLevelProduceList()
        for _, produce in pairs(maxLevelProduceList) do
          local formulaId = produce:GetFormulaId()
          if not unlockFormulaIDList[formulaId] and produce:GetReplacedId() == 0 and produce:CheckWithinTheTimeFrame() then
            local level = produce:GetLevel()
            local productList = produce:GetProductList()
            local materialList = produce:GetMaterialList()
            local isMaterialEnough = produce:IsMaterialEnough()
            for _, product in pairs(productList) do
              if itemId == product.Id then
                local sourceInfo = {}
                sourceInfo[formulaId] = {}
                sourceInfo[formulaId].name = itemName
                sourceInfo[formulaId].bEnough = isMaterialEnough
                sourceInfo[formulaId].bUnlock = false
                sourceInfo[formulaId].deviceName = deviceName
                sourceInfo[formulaId].Level = level
                sourceInfo[formulaId].materialList = {}
                for _, material in pairs(materialList) do
                  table.insert(sourceInfo[formulaId].materialList, {
                    itemId = material.Id
                  })
                end
                table.insert(self._itemUsageAndSourceList[itemId].SourceList, sourceInfo)
                break
              end
            end
            for _, material in pairs(materialList) do
              if itemId == material.Id then
                local usageInfo = {}
                usageInfo[formulaId] = {}
                usageInfo[formulaId].name = self:GetItemBase(productList[1].Id).name
                usageInfo[formulaId].bEnough = isMaterialEnough
                usageInfo[formulaId].bUnlock = false
                usageInfo[formulaId].deviceName = deviceName
                usageInfo[formulaId].Level = level
                usageInfo[formulaId].useMaterialList = {}
                for _, item in pairs(materialList) do
                  table.insert(usageInfo[formulaId].useMaterialList, {
                    itemId = item.Id
                  })
                end
                table.insert(self._itemUsageAndSourceList[itemId].UsageList, usageInfo)
                break
              end
            end
          end
        end
      end
    end
  end
  return self._itemUsageAndSourceList[itemId]
end

-- Original source @BlackSiteField.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:ClearItemUsageAndSourceList]
BlackSiteField.ClearItemUsageAndSourceList = function(self)
  self._itemUsageAndSourceList = {}
end

-- Original source @BlackSiteField.lua, lines 249-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetCurWeeks]
BlackSiteField.GetCurWeeks = function(self)
  if self._curWeeks then
    return self._curWeeks
  end
  return self:SetCurWeeks()
end

-- Original source @BlackSiteField.lua, lines 257-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:SetCurWeeks]
BlackSiteField.SetCurWeeks = function(self)
  local localTimestamp = Facade.ClockManager:GetLocalTimestamp()
  if not localTimestamp then
    logerror("azhengzheng:local timestamp is nil!")
    return 0
  end
  self._curWeeks = localTimestamp < 345600 and 1 or math.floor((localTimestamp - 345600) / 604800) + 2
  return self._curWeeks
end

-- Original source @BlackSiteField.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:SetCurTabIdx]
BlackSiteField.SetCurTabIdx = function(self, idx)
  self._curTabIdx = idx or self._curTabIdx
end

-- Original source @BlackSiteField.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetCurTabIdx]
BlackSiteField.GetCurTabIdx = function(self)
  return self._curTabIdx
end

-- Original source @BlackSiteField.lua, lines 277-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:CheckFormulaCollectBtnCDFinish]
BlackSiteField.CheckFormulaCollectBtnCDFinish = function(self)
  local localTimestamp = Facade.ClockManager:GetLocalTimestamp()
  if math.abs(localTimestamp - self._lastCollectFormulaTimestamp) >= BlackSiteDefine.EBlackSiteBtnCD.FormulaCollect then
    self._lastCollectFormulaTimestamp = localTimestamp
    return true
  end
  return false
end

-- Original source @BlackSiteField.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:SetLastFocusWidget]
BlackSiteField.SetLastFocusWidget = function(self, widget)
  self._lastFocusWidget = widget
end

-- Original source @BlackSiteField.lua, lines 292-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetLastFocusWidget]
BlackSiteField.GetLastFocusWidget = function(self)
  local lastFocusWidget = self._lastFocusWidget
  self._lastFocusWidget = nil
  return lastFocusWidget
end

-- Original source @BlackSiteField.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:SetLastProduceFocusWidget]
BlackSiteField.SetLastProduceFocusWidget = function(self, widget)
  self._lastProduceFocusWidget = widget
end

-- Original source @BlackSiteField.lua, lines 302-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetLastProduceFocusWidget]
BlackSiteField.GetLastProduceFocusWidget = function(self)
  local lastProduceFocusWidget = self._lastProduceFocusWidget
  self._lastProduceFocusWidget = nil
  return lastProduceFocusWidget
end

-- Original source @BlackSiteField.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:SetIsEnteringCollectionRoom]
BlackSiteField.SetIsEnteringCollectionRoom = function(self, isEntering)
  self._isEnteringCollectionRoom = isEntering
end

-- Original source @BlackSiteField.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetIsEnteringCollectionRoom]
BlackSiteField.GetIsEnteringCollectionRoom = function(self)
  return self._isEnteringCollectionRoom
end

-- Original source @BlackSiteField.lua, lines 316-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:CheckBtnCDFinishByType]
BlackSiteField.CheckBtnCDFinishByType = function(self, type, tip)
  if not type or not BlackSiteDefine.EBlackSiteBtnCD[type] then
    if tip then
      Module.CommonTips:ShowSimpleTip(tip)
    end
    return false
  end
  local localTimestamp = Facade.ClockManager:GetLocalTimestamp()
  if not self._btnCDFinishList[type] or localTimestamp - self._btnCDFinishList[type] >= BlackSiteDefine.EBlackSiteBtnCD[type] then
    self._btnCDFinishList[type] = localTimestamp
    return true
  end
  if tip then
    Module.CommonTips:ShowSimpleTip(tip)
  end
  return false
end

-- Original source @BlackSiteField.lua, lines 339-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetDeviceOpenCacheByID]
BlackSiteField.GetDeviceOpenCacheByID = function(self, deviceID)
  if not deviceID then
    return false
  end
  if self._deviceOpenCacheList[deviceID] then
    return true
  end
  local deviceData = Module.BlackSite:GetDeviceData(deviceID)
  if deviceData and deviceData:GetBShowInMain() ~= 0 then
    self._deviceOpenCacheList[deviceID] = true
  end
  return self._deviceOpenCacheList[deviceID]
end

-- Original source @BlackSiteField.lua, lines 357-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:GetBlackSiteOnlyProductIDList]
BlackSiteField.GetBlackSiteOnlyProductIDList = function(self)
  if not self._blackSiteOnlyProductIDList then
    self._blackSiteOnlyProductIDList = {}
    local blackSiteOnlyProductDataTable = Facade.TableManager:GetTable("SafeHouseOnlyProduct")
    for _, dataRow in pairs(blackSiteOnlyProductDataTable) do
      table.insert(self._blackSiteOnlyProductIDList, dataRow.ProductID)
    end
  end
  return self._blackSiteOnlyProductIDList
end

-- Original source @BlackSiteField.lua, lines 370-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BlackSiteModule.BlackSiteField][string:CheckIsBlackSiteOnlyProductByItemID]
BlackSiteField.CheckIsBlackSiteOnlyProductByItemID = function(self, itemID)
  if not itemID then
    logerror("azhengzheng:item ID is nil!")
    return
  end
  if not self._isBlackSiteOnlyProductList then
    self._isBlackSiteOnlyProductList = {}
    local blackSiteOnlyProductDataTable = Facade.TableManager:GetTable("SafeHouseOnlyProduct")
    for _, dataRow in pairs(blackSiteOnlyProductDataTable) do
      self._isBlackSiteOnlyProductList[dataRow.ProductID] = true
    end
  end
  return self._isBlackSiteOnlyProductList[itemID]
end

return BlackSiteField
