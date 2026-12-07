-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.BlackSiteServer
-- Debug sources: @BlackSiteServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BlackSiteServer = {}

-- Original source @BlackSiteServer.lua, lines 14-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:Ctor]
BlackSiteServer.Ctor = function(self)
  self._deviceId2Data = {}
  self._checkItemCanBeBuild = {}
  self._isFirstGetInfoSuccess = true
  self._formulaID2CollectState = {}
  self._formulaID2Limit = {}
end

-- Original source @BlackSiteServer.lua, lines 27-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:OnInitServer]
BlackSiteServer.OnInitServer = function(self)
  self.Events = {
    evtAuctionTaxDiscountUpdate = LuaEvent:NewIns("evtAuctionTaxDiscountUpdate"),
    evtBlackSiteUpgradeSuccess2Auction = LuaEvent:NewIns("evtBlackSiteUpgradeSuccess2Auction"),
    evtBlackSiteProductionLineStatusChangeNotificationRedDotUpdate = LuaEvent:NewIns("evtBlackSiteProductionLineStatusChangeNotificationRedDotUpdate"),
    evtBlackSiteDeviceUnlockNotificationRedDotRefresh = LuaEvent:NewIns("evtBlackSiteDeviceUnlockNotificationRedDotRefresh"),
    evtBlackSiteUpgradeSuccess2Warehouse = LuaEvent:NewIns("evtBlackSiteUpgradeSuccess2Warehouse"),
    evtBlackSiteFirstGetInfoSuccess = LuaEvent:NewIns("evtBlackSiteFirstGetInfoSuccess"),
    evtBlackSiteFormulaCollectStateChange = LuaEvent:NewIns("evtBlackSiteFormulaCollectStateChange"),
    evtBlackSiteSubmitUpgradePropSuccess = LuaEvent:NewIns("evtBlackSiteSubmitUpgradePropSuccess"),
    evtBlackSiteFormulaLimitChange = LuaEvent:NewIns("evtBlackSiteFormulaLimitChange"),
    evtCollectionRoomLevelUpdate = LuaEvent:NewIns("evtCollectionRoomLevelUpdate")
  }
  self:OutputLog("OnInitServer")
  self:InitDataTable()
end

-- Original source @BlackSiteServer.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:OutputLog]
BlackSiteServer.OutputLog = function(self, log)
  logerror("azhengzheng:", log)
end

-- Original source @BlackSiteServer.lua, lines 48-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:InitDataTable]
BlackSiteServer.InitDataTable = function(self)
  local str = ""
  local idSort = {}
  self._deviceMaxLevel = {}
  self._upgradeTableInfo = {}
  self._cacheUpgradeTableInfo = {}
  local blackSiteUpgradeTable = Facade.TableManager:GetTable("SafeHouse/SafeHouseUpgrade")
  for _, value in pairs(blackSiteUpgradeTable) do
    table.insert(idSort, value)
    if not self._upgradeTableInfo[value.DeviceId] then
      self._upgradeTableInfo[value.DeviceId] = {}
      self._cacheUpgradeTableInfo[value.DeviceId] = {}
    end
    self._cacheUpgradeTableInfo[value.DeviceId][value.Level] = {}
    self._cacheUpgradeTableInfo[value.DeviceId][value.Level].Description = value.Description
    self._cacheUpgradeTableInfo[value.DeviceId][value.Level].BuildingBP = value.BuildingBP
    self._cacheUpgradeTableInfo[value.DeviceId][value.Level].IconPath = value.IconPath
    local upgradeTableInfoRow = {
      ItemList = value.ItemList,
      DeviceList = value.DeviceList,
      SeasonLevel = value.SeasonLevel,
      Time = value.Time,
      QualityList = value.QualityList,
      UnlockSystemList = value.UnlockSystemList,
      TaskList = value.TaskList,
      SafeHouseDegree = value.SafeHouseDegree,
      Description = value.Description,
      BuildingBP = value.BuildingBP,
      IconPath = value.IconPath
    }
    self._upgradeTableInfo[value.DeviceId][value.Level] = upgradeTableInfoRow
    if not self._deviceMaxLevel[value.DeviceId] or self._deviceMaxLevel[value.DeviceId] < value.Level then
      self._deviceMaxLevel[value.DeviceId] = value.Level
    end
    local itemList = string.split(value.ItemList, ";")
    for _, value in pairs(itemList) do
      if not string.isempty(value) then
        self._checkItemCanBeBuild[tonumber(string.split(value, ":")[1])] = true
      end
    end
  end
  table.sort(idSort, function(a, b)
    return a.Id < b.Id
  end)
  for _, value in pairs(idSort) do
    str = str .. value.DeviceId .. "&" .. value.Level .. "&" .. value.ItemList .. "&" .. value.DeviceList .. "&" .. value.SeasonLevel .. "&" .. value.Time .. "&" .. value.QualityList .. "&" .. value.UnlockSystemList .. "&" .. value.TaskList .. "&" .. math.ceil(value.SafeHouseDegree) .. "&"
  end
  self._upgradeTableMD5 = LuaExtension.String2UpperMD5(str)
  str = ""
  idSort = {}
  self._formulaTableInfo = {}
  self._formulaId2DeviceId = {}
  local blackSiteFormulaTable = Facade.TableManager:GetTable("SafeHouse/SafeHouseFormula")
  for _, value in pairs(blackSiteFormulaTable) do
    table.insert(idSort, value)
    if not self._formulaTableInfo[value.DeviceId] then
      self._formulaTableInfo[value.DeviceId] = {}
    end
    if not self._formulaTableInfo[value.DeviceId][value.Level] then
      self._formulaTableInfo[value.DeviceId][value.Level] = {}
    end
    local formulaTableInfoRow = {
      MaterialList = value.MaterialList,
      ProductList = value.ProductList,
      DeviceId = value.DeviceId,
      Level = value.Level,
      Id = value.Id,
      Time = value.Time,
      Type = value.Type,
      MaxLoopTimes = value.MaxLoopTimes,
      IsBind = value.IsBind,
      DefaultSort = value.DefaultSort,
      ReplacedId = value.ReplacedId,
      StartTime = value.StartTime,
      EndTime = value.EndTime,
      UnlockSystemList = value.UnlockSystemList or ""
    }
    table.insert(self._formulaTableInfo[value.DeviceId][value.Level], formulaTableInfoRow)
    self._formulaId2DeviceId[value.Id] = value.DeviceId
  end
  table.sort(idSort, function(a, b)
    return a.MajorKey < b.MajorKey
  end)
  for _, value in pairs(idSort) do
    str = str .. value.Id .. "&" .. value.DeviceId .. "&" .. value.Level .. "&" .. value.MaterialList .. "&" .. value.ProductList .. "&" .. value.WeightProductList .. "&" .. value.Time .. "&" .. value.Type .. "&" .. value.MaxLoopTimes .. "&" .. value.IsBind .. "&" .. value.ReplacedId .. "&" .. value.StartTime .. "&" .. value.EndTime .. "&" .. value.UnlockSystemList
  end
  self._formulaTableMD5 = LuaExtension.String2UpperMD5(str)
end

-- Original source @BlackSiteServer.lua, lines 152-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:OnLoadingLogin2Frontend]
BlackSiteServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:BlackSiteGetConfigReq(function()
    self:BlackSiteGetInfoReq()
  end)
end

-- Original source @BlackSiteServer.lua, lines 158-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:OnGameFlowChangeEnter]
BlackSiteServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHallToSafeHouse or gameFlowType == EGameFlowStageType.GameToSafeHouse or gameFlowType == EGameFlowStageType.ModeHallToLobbySOLChallenge or gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge then
    if not self._formulaTableInfo or not self._upgradeTableInfo then
      self:InitDataTable()
    end
    self:BlackSiteGetConfigReq(function()
      self:BlackSiteGetInfoReq()
    end)
  end
end

-- Original source @BlackSiteServer.lua, lines 173-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:BlackSiteGetConfigReq]
BlackSiteServer.BlackSiteGetConfigReq = function(self, callBack)
  self._isRightConfig = nil
  local req = pb.CSSafehouseGetConfigReq:New()
  req.upgrade_sign = self._upgradeTableMD5
  req.formula_sign = self._formulaTableMD5
  req:Request(function(res)
    if res.result == 0 then
      self._isRightConfig = true
      if next(res.upgrade_cfg) then
        self._upgradeTableMD5 = res.new_upgrade_sign
        self:OutputLog("upgrade table MD5 is different")
        self._deviceMaxLevel = {}
        self._upgradeTableInfo = {}
        self._checkItemCanBeBuild = {}
        for _, value in pairs(res.upgrade_cfg) do
          if not self._upgradeTableInfo[value.device_id] then
            self._upgradeTableInfo[value.device_id] = {}
          end
          if not self._upgradeTableInfo[value.device_id][value.lvl] then
            self._upgradeTableInfo[value.device_id][value.lvl] = {}
          end
          self._upgradeTableInfo[value.device_id][value.lvl].ItemList = ""
          for _, material in pairs(value.material_list) do
            self._upgradeTableInfo[value.device_id][value.lvl].ItemList = self._upgradeTableInfo[value.device_id][value.lvl].ItemList .. material.prop_id .. ":" .. material.num .. ";"
            self._checkItemCanBeBuild[tonumber(material.prop_id)] = true
          end
          self._upgradeTableInfo[value.device_id][value.lvl].DeviceList = value.device_list
          self._upgradeTableInfo[value.device_id][value.lvl].SeasonLevel = value.season_lvl
          self._upgradeTableInfo[value.device_id][value.lvl].Time = value.time
          self._upgradeTableInfo[value.device_id][value.lvl].QualityList = value.quality_list
          self._upgradeTableInfo[value.device_id][value.lvl].UnlockSystemList = value.unlock_system_list
          self._upgradeTableInfo[value.device_id][value.lvl].TaskList = ""
          for _, task in ipairs(value.task_list) do
            self._upgradeTableInfo[value.device_id][value.lvl].TaskList = self._upgradeTableInfo[value.device_id][value.lvl].TaskList .. task .. ","
          end
          self._upgradeTableInfo[value.device_id][value.lvl].SafeHouseDegree = value.safehouse_degree
          if self._cacheUpgradeTableInfo[value.device_id] and self._cacheUpgradeTableInfo[value.device_id][value.lvl] then
            self._upgradeTableInfo[value.device_id][value.lvl].Description = self._cacheUpgradeTableInfo[value.device_id][value.lvl].Description
            self._upgradeTableInfo[value.device_id][value.lvl].BuildingBP = self._cacheUpgradeTableInfo[value.device_id][value.lvl].BuildingBP
            self._upgradeTableInfo[value.device_id][value.lvl].IconPath = self._cacheUpgradeTableInfo[value.device_id][value.lvl].IconPath
          else
            self:OutputLog("device " .. value.device_id .. ",level " .. value.lvl .. ",description and icon path is nil")
          end
          if not self._deviceMaxLevel[value.device_id] or self._deviceMaxLevel[value.device_id] < value.lvl then
            self._deviceMaxLevel[value.device_id] = value.lvl
          end
        end
        for key in pairs(self._deviceId2Data) do
          self._deviceId2Data[key]:LoadUpgradeCondition(true)
        end
      end
      if next(res.formula_cfg) then
        self._formulaTableMD5 = res.new_formula_sign
        self:OutputLog("formula table MD5 is different")
        self._formulaTableInfo = {}
        self._formulaId2DeviceId = {}
        for _, value in pairs(res.formula_cfg) do
          if not self._formulaTableInfo[value.device_id] then
            self._formulaTableInfo[value.device_id] = {}
          end
          if not self._formulaTableInfo[value.device_id][value.level] then
            self._formulaTableInfo[value.device_id][value.level] = {}
          end
          local formulaStruct = {}
          formulaStruct.MaterialList = ""
          for _, material in ipairs(value.material_list) do
            formulaStruct.MaterialList = formulaStruct.MaterialList .. material.prop_id .. ":" .. material.num .. ";"
          end
          formulaStruct.ProductList = ""
          for _, product in pairs(value.product_list) do
            formulaStruct.ProductList = formulaStruct.ProductList .. product.prop_id .. ":" .. product.num .. ";"
          end
          formulaStruct.DeviceId = value.device_id
          formulaStruct.Level = value.level
          formulaStruct.Id = value.forumla_id
          formulaStruct.Time = value.time
          formulaStruct.Type = value.type
          formulaStruct.MaxLoopTimes = value.max_loop_times
          formulaStruct.IsBind = value.is_bind
          formulaStruct.ReplacedId = value.replaced_forumla_id
          formulaStruct.StartTime = value.start_time
          formulaStruct.EndTime = value.end_time
          formulaStruct.DefaultSort = value.default_sort
          formulaStruct.UnlockSystemList = ""
          for _, us in pairs(value.unlock_system) do
            formulaStruct.UnlockSystemList = us.boss_type .. ":" .. us.level
          end
          table.insert(self._formulaTableInfo[value.device_id][value.level], formulaStruct)
          self._formulaId2DeviceId[value.forumla_id] = value.device_id
        end
        for key in pairs(self._deviceId2Data) do
          self._deviceId2Data[key]:InitProduceList(true)
        end
      end
      callBack()
    end
  end)
end

-- Original source @BlackSiteServer.lua, lines 280-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:BlackSiteGetInfoReq]
BlackSiteServer.BlackSiteGetInfoReq = function(self, deviceId, callBack)
  self._isRightInfo = nil
  local req = pb.CSSafehouseGetInfoReq:New()
  req.device_id = deviceId or 0
  req:Request(function(res)
    if res.result == 0 then
      self._isRightInfo = true
      for _, value in pairs(res.devices) do
        if not self._deviceId2Data[value.device_id] then
          self._deviceId2Data[value.device_id] = BlackSiteDevice:NewIns(value)
        else
          if value.device_id == EBlackSiteDeviceName2Id.CollectionRoom and value.level > self._deviceId2Data[value.device_id].level then
            self.Events.evtCollectionRoomLevelUpdate:Invoke(EBlackSiteDeviceName2Id.CollectionRoom)
          end
          self._deviceId2Data[value.device_id]:UpdateProto(value)
        end
      end
      Timer.DelayCall(0.25, function()
        self.Events.evtBlackSiteProductionLineStatusChangeNotificationRedDotUpdate:Invoke()
      end, self)
      if self._isFirstGetInfoSuccess then
        self._isFirstGetInfoSuccess = nil
        self.Events.evtBlackSiteFirstGetInfoSuccess:Invoke()
      end
      self:SetFormulaID2CollectState(res.favorite_formula_ids)
      self:SetFormulaID2Limit(res.limit_formulas)
    end
    if callBack then
      callBack(res.result)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @BlackSiteServer.lua, lines 326-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:BlackSiteSubmitUpgradePropReq]
BlackSiteServer.BlackSiteSubmitUpgradePropReq = function(self, deviceID, submitPropList, callback)
  local req = pb.CSSafehouseSubmitUpgradePropReq:New()
  req.device_id = deviceID
  req.submit_prop_list = submitPropList
  req:Request(function(res)
    if res.result ~= 0 then
      logerror("BlackSiteSubmitUpgradePropReq:result = " .. res.result)
      return
    end
    self._deviceId2Data[res.device_id]:SetMaterialList(res.upgrade_prop_list)
    self.Events.evtBlackSiteSubmitUpgradePropSuccess:Invoke(res.device_id)
    if callback then
      callback()
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @BlackSiteServer.lua, lines 346-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:BlackSiteUpgradeReq]
BlackSiteServer.BlackSiteUpgradeReq = function(self, deviceId, callBack)
  local req = pb.CSSafehouseUpgradeReq:New()
  req.device_id = deviceId
  req:Request(function(res)
    if res.result == 0 then
      self._deviceId2Data[deviceId]:UpdateProto(res.device)
    end
    callBack(res.result)
  end)
end

-- Original source @BlackSiteServer.lua, lines 359-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:BlackSiteReceiveAwardReq]
BlackSiteServer.BlackSiteReceiveAwardReq = function(self, deviceId, callBack)
  local req = pb.CSSafehouseReceiveAwardReq:New()
  req.device_id = deviceId
  req:Request(function(res)
    callBack(res.result)
  end, {bEnableHighFrequency = true})
end

-- Original source @BlackSiteServer.lua, lines 372-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:BlackSiteProduceReq]
BlackSiteServer.BlackSiteProduceReq = function(self, deviceId, formulaId, mobile_push_token, callBack)
  local req = pb.CSSafehouseProduceReq:New()
  req.device_id = deviceId
  req.formula_id = formulaId
  req.mobile_push_token = mobile_push_token
  req:Request(function(res)
    if res.result == 0 then
      self._deviceId2Data[deviceId]:StartProduce(formulaId, res.produce_info)
      self:UpdateFormulaID2Limit(res.produce_info)
    end
    callBack(res.result)
  end)
end

-- Original source @BlackSiteServer.lua, lines 388-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:BlackSiteProduceTerminateReq]
BlackSiteServer.BlackSiteProduceTerminateReq = function(self, deviceId, callBack)
  local req = pb.CSSafehouseProduceTerminateReq:New()
  req.device_id = deviceId
  req:Request(function(res)
    if res.result == 0 then
      self._deviceId2Data[deviceId]:StopProduce()
    end
    callBack(res.result)
  end)
end

-- Original source @BlackSiteServer.lua, lines 401-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:BlackSiteGetAuctionTaxDiscountReq]
BlackSiteServer.BlackSiteGetAuctionTaxDiscountReq = function(self)
  local req = pb.CSSafehouseGetAuctionTaxDiscountReq:New()
  req:Request(function(res)
    if res.result == 0 then
      self.Events.evtAuctionTaxDiscountUpdate:Invoke(res.discount)
    end
  end)
end

-- Original source @BlackSiteServer.lua, lines 412-423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:BlackSiteGetPlayerDeviceReq]
BlackSiteServer.BlackSiteGetPlayerDeviceReq = function(self, playerId, callBack)
  local req = pb.CSSafehouseGetPlayerDeviceReq:New()
  req.player_id = playerId
  req:Request(function(res)
    if res.result == 0 then
      callBack(res.device_infos)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @BlackSiteServer.lua, lines 425-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:BlackSiteFormulaFavoriteReq]
BlackSiteServer.BlackSiteFormulaFavoriteReq = function(self, formulaID, callBack)
  logerror("hotfix123525669")
  local req = pb.CSSafehouseFormulaFavoriteReq:New()
  req.formula_ids = {formulaID}
  req.is_cancel = self._formulaID2CollectState[formulaID]
  req:Request(function(res)
    if res.result == 0 then
      self._lastCollectState = true
      self:SetFormulaID2CollectState(res.favorite_formula_ids)
      self.Events.evtBlackSiteFormulaCollectStateChange:Invoke()
    end
    if callBack then
      callBack(res.result)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @BlackSiteServer.lua, lines 449-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetDeviceFormulaDataRow]
BlackSiteServer.GetDeviceFormulaDataRow = function(self, deviceId, level)
  return self._formulaTableInfo[deviceId][level]
end

-- Original source @BlackSiteServer.lua, lines 453-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetUpgradeTableInfo]
BlackSiteServer.GetUpgradeTableInfo = function(self)
  return self._upgradeTableInfo
end

-- Original source @BlackSiteServer.lua, lines 457-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetFormulaTableInfo]
BlackSiteServer.GetFormulaTableInfo = function(self)
  return self._formulaTableInfo
end

-- Original source @BlackSiteServer.lua, lines 461-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetIsRightInfo]
BlackSiteServer.GetIsRightInfo = function(self)
  return self._isRightInfo
end

-- Original source @BlackSiteServer.lua, lines 465-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetIsRightConfig]
BlackSiteServer.GetIsRightConfig = function(self)
  return self._isRightConfig
end

-- Original source @BlackSiteServer.lua, lines 469-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetDeviceData]
BlackSiteServer.GetDeviceData = function(self, deviceId)
  return self._deviceId2Data[deviceId]
end

-- Original source @BlackSiteServer.lua, lines 473-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetAllDeviceData]
BlackSiteServer.GetAllDeviceData = function(self)
  return self._deviceId2Data
end

-- Original source @BlackSiteServer.lua, lines 477-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetDeviceUpgradeDataRow]
BlackSiteServer.GetDeviceUpgradeDataRow = function(self, deviceId, level)
  if not deviceId then
    logerror("azhengzheng:not device ID")
    return nil
  end
  if not level then
    logerror("azhengzheng:not level")
    return nil
  end
  if not self._upgradeTableInfo then
    logerror("azhengzheng:not upgrade table info")
    return nil
  end
  if not self._upgradeTableInfo[deviceId] then
    logerror("azhengzheng:not upgrade table info, device " .. deviceId)
    return nil
  end
  if not self._upgradeTableInfo[deviceId][level] then
    logerror("azhengzheng:not upgrade table info, device " .. deviceId .. ", level " .. level)
    return nil
  end
  return self._upgradeTableInfo[deviceId][level]
end

-- Original source @BlackSiteServer.lua, lines 507-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetDeviceMaxLevel]
BlackSiteServer.GetDeviceMaxLevel = function(self, deviceId)
  return self._deviceMaxLevel[deviceId]
end

-- Original source @BlackSiteServer.lua, lines 511-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:CheckCanProduce]
BlackSiteServer.CheckCanProduce = function(self, deviceId)
  if self._formulaTableInfo and self._formulaTableInfo[deviceId] then
    return true
  end
  return false
end

-- Original source @BlackSiteServer.lua, lines 519-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetFormulaSourceDeviceData]
BlackSiteServer.GetFormulaSourceDeviceData = function(self, formulaId)
  return self._formulaId2DeviceId[formulaId] and self._deviceId2Data[self._formulaId2DeviceId[formulaId]]
end

-- Original source @BlackSiteServer.lua, lines 523-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:CheckItemCanBeBuild]
BlackSiteServer.CheckItemCanBeBuild = function(self, itemId)
  return self._checkItemCanBeBuild[itemId]
end

-- Original source @BlackSiteServer.lua, lines 527-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:SetFormulaID2CollectState]
BlackSiteServer.SetFormulaID2CollectState = function(self, favoriteFormulaIDs)
  self._formulaID2CollectState = {}
  for _, formulaID in pairs(favoriteFormulaIDs) do
    self._formulaID2CollectState[formulaID] = true
  end
end

-- Original source @BlackSiteServer.lua, lines 535-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetFormulaCollectStateByID]
BlackSiteServer.GetFormulaCollectStateByID = function(self, formulaID)
  return self._formulaID2CollectState[formulaID]
end

-- Original source @BlackSiteServer.lua, lines 540-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:SetFormulaID2Limit]
BlackSiteServer.SetFormulaID2Limit = function(self, limitFormulas)
  self._formulaID2Limit = {}
  for _, value in pairs(limitFormulas) do
    self._formulaID2Limit[value.formula_id] = {
      limit_type = value.limit_type,
      limit_num = value.limit_num,
      curr_num = value.curr_num,
      next_update_time = value.next_update_time
    }
  end
end

-- Original source @BlackSiteServer.lua, lines 554-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:UpdateFormulaID2Limit]
BlackSiteServer.UpdateFormulaID2Limit = function(self, produceInfo)
  if not produceInfo.limit_formula then
    return
  end
  self._formulaID2Limit[produceInfo.limit_formula.formula_id] = {
    limit_type = produceInfo.limit_formula.limit_type,
    limit_num = produceInfo.limit_formula.limit_num,
    curr_num = produceInfo.limit_formula.curr_num,
    next_update_time = produceInfo.limit_formula.next_update_time
  }
  self.Events.evtBlackSiteFormulaLimitChange:Invoke(produceInfo.limit_formula.formula_id)
end

-- Original source @BlackSiteServer.lua, lines 569-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetFormulaLimitByID]
BlackSiteServer.GetFormulaLimitByID = function(self, formulaID)
  return self._formulaID2Limit[formulaID]
end

-- Original source @BlackSiteServer.lua, lines 574-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:CheckFormulaIsLimitedByID]
BlackSiteServer.CheckFormulaIsLimitedByID = function(self, formulaID)
  local formulaLimit = self:GetFormulaLimitByID(formulaID)
  return formulaLimit and formulaLimit.curr_num == formulaLimit.limit_num
end

-- Original source @BlackSiteServer.lua, lines 581-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:TryResetLimitFormulaInfo]
BlackSiteServer.TryResetLimitFormulaInfo = function(self)
  local localTimestamp = Facade.ClockManager:GetLocalTimestamp()
  if not localTimestamp then
    return
  end
  for _, value in pairs(self._formulaID2Limit) do
    if value.next_update_time and localTimestamp >= value.next_update_time then
      value.curr_num = 0
      local interval = value.limit_type == 1 and 86400 or 604800
      value.next_update_time = math.max(math.ceil((localTimestamp - value.next_update_time) / interval), 1) * interval + value.next_update_time
    end
  end
end

-- Original source @BlackSiteServer.lua, lines 598-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetShortestResetLimitFormulaInfoTime]
BlackSiteServer.GetShortestResetLimitFormulaInfoTime = function(self)
  local recentResetLimitFormulaInfoTimestamp = math.maxinteger
  for _, value in pairs(self._formulaID2Limit) do
    if value.next_update_time and recentResetLimitFormulaInfoTimestamp > value.next_update_time then
      recentResetLimitFormulaInfoTimestamp = value.next_update_time
    end
  end
  if recentResetLimitFormulaInfoTimestamp == math.maxinteger then
    return
  end
  local shortestResetLimitFormulaInfoTime = recentResetLimitFormulaInfoTimestamp - Facade.ClockManager:GetLocalTimestamp()
  if shortestResetLimitFormulaInfoTime < 0 then
    return 0
  end
  return shortestResetLimitFormulaInfoTime
end

-- Original source @BlackSiteServer.lua, lines 620-627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetLastCollectState]
BlackSiteServer.GetLastCollectState = function(self)
  if self._lastCollectState then
    self._lastCollectState = nil
    return true
  end
  return false
end

-- Original source @BlackSiteServer.lua, lines 629-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:ClearServerData]
BlackSiteServer.ClearServerData = function(self)
  self._deviceId2Data = {}
  self._formulaTableInfo = nil
  self._upgradeTableInfo = nil
  self._isFirstGetInfoSuccess = true
end

return BlackSiteServer
