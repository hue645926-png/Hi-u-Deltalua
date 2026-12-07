-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.BlackSiteStruct.BlackSiteDevice
-- Debug source: @BlackSiteDevice.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/BlackSiteStruct/BlackSiteDevice.lua
-- Native chunk: module_bytecode/000011_BlackSiteDevice.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

BlackSiteDevice = class("BlackSiteDevice", LuaObject)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
require("DFM.Business.DataStruct.BlackSiteStruct.BlackSiteDefine")

function BlackSiteDevice:Ctor(proto)
  self.formulaId = 0
  self.produceList = {}
  self.materialList = {}
  self.levelProduceList = {}
  self.levelProductList = {}
  self.unlockGainIconPathList = {}
  self._blackSitePreconditions = {}
  self.unlockGainDescriptionList = {}
  self.levelUnlockGainDescripitonList = {}
  self:UpdateProto(proto)
  self:BindDataTable()
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self.DeviceUnlockNotificationRedDotUpdate, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtOnCultureChanged, self._OnCultureChanged, self)
end

function BlackSiteDevice:UpdateProto(proto)
  self:SetMaterialList(proto.upgrade_prop_list)
  self.deviceId = proto.device_id
  self.upgradeEndTime = proto.upgrade_end_time
  if self.level ~= proto.level then
    self.level = proto.level
    self.nextLevel = self.level + 1
    self:LoadUpgradeCondition()
    self:InitProduceList()
  end
  if not self:IsMaxLevel() then
    self:ProofreadUpgradeEndTime()
  end
  if proto.produce_line.formula_id == 0 then
    if self.formulaId ~= 0 then
      self.produceList[self.formulaId]:ReTime()
      self.formulaId = 0
    end
  else
    self.formulaId = proto.produce_line.formula_id
    if self.produceList[self.formulaId] then
      self.produceList[self.formulaId]:UpdateProto(proto.produce_line)
    end
  end
  self:CreateUpgradeTimer()
  self:DeviceUnlockNotificationRedDotUpdate()
  Module.BlackSite:SetRedDotStateDirty()
  self:ProduceLineIdleNotifyRedDotRefresh()
end

function BlackSiteDevice:InitProduceList(serverCall)
  self.canProduce = Server.BlackSiteServer:CheckCanProduce(self.deviceId)
  if self.canProduce then
    if serverCall then
      self.levelProduceList = {}
      self.maxLevelProduceList = nil
      self.levelProductList = {}
      self.maxLevelProductList = nil
      Module.BlackSite.Field:ClearAllProduceList()
      Module.BlackSite.Field:ClearItemUsageAndSourceList()
    end
    if self.level ~= 0 then
      self.produceList = {}
      for level = 1, self.level do
        local levelProduceList = self:GetLevelProduceList(level)
        for _, produce in pairs(levelProduceList) do
          self.produceList[produce:GetFormulaId()] = produce
        end
      end
    end
  end
end

function BlackSiteDevice:BindDataTable()
  if Module.BlackSite.Config.Table and Module.BlackSite.Config.Table.BlackSiteDevice and Module.BlackSite.Config.Table.BlackSiteDevice[self.deviceId] then
    self.name = Module.BlackSite.Config.Table.BlackSiteDevice[self.deviceId].Name
    self.type = Module.BlackSite.Config.Table.BlackSiteDevice[self.deviceId].Type
    self.bigIconPath = Module.BlackSite.Config.Table.BlackSiteDevice[self.deviceId].BigIconPath
    self.bShowInMain = Module.BlackSite.Config.Table.BlackSiteDevice[self.deviceId].BShowInMain
    self.description = Module.BlackSite.Config.Table.BlackSiteDevice[self.deviceId].Description
    self.descForUpgrade = Module.BlackSite.Config.Table.BlackSiteDevice[self.deviceId].DescForUpgrade or "-"
    self.littleIconPath = Module.BlackSite.Config.Table.BlackSiteDevice[self.deviceId].LitteIconPath
    self.showInStrategicSelection = Module.BlackSite.Config.Table.BlackSiteDevice[self.deviceId].ShowInStrategicSelection
  else
    Module.BlackSite:OutputLog("Device " .. self.deviceId .. " config is nil!")
  end
end

function BlackSiteDevice:LoadUpgradeCondition(serverCall)
  if serverCall then
    self.unlockGainIconPathList = {}
    self.unlockGainDescriptionList = {}
    self.levelUnlockGainDescripitonList = {}
  end
  self.maxLevel = Server.BlackSiteServer:GetDeviceMaxLevel(self.deviceId)
  local deviceUpgradeDataRow = Server.BlackSiteServer:GetDeviceUpgradeDataRow(self.deviceId, self.nextLevel)
  if deviceUpgradeDataRow then
    self.time = deviceUpgradeDataRow.Time
    self._blackSitePreconditions = {}
    table.insert(self._blackSitePreconditions, {
      Type = BlackSiteDefine.EBlackSitePreconditionsType.SeasonLevel,
      Text = string.format(Module.BlackSite.Config.Loc.BlackSitePreconditionsSeasonLevel, deviceUpgradeDataRow.SeasonLevel),
      SeasonLevel = deviceUpgradeDataRow.SeasonLevel,
      Tip = Module.BlackSite.Config.Loc.BlackSitePleaseIncreaseYourActionLevel
    })
    if not string.isempty(deviceUpgradeDataRow.DeviceList) then
      local deviceList = string.split(deviceUpgradeDataRow.DeviceList, ";")
      if #deviceList ~= 0 then
        for _, value in pairs(deviceList) do
          if not string.isempty(value) then
            local idAndLevel = string.split(value, ":")
            local id = tonumber(idAndLevel[1])
            local level = tonumber(idAndLevel[2])
            table.insert(self._blackSitePreconditions, {
              Type = BlackSiteDefine.EBlackSitePreconditionsType.DeviceLevel,
              Text = string.format(Module.BlackSite.Config.Loc.BlackSitePreconditionsDeviceLevel, Module.BlackSite.Config.Table.BlackSiteDevice[id].Name, level),
              DeviceId = id,
              DeviceLevel = level,
              Tip = string.format(Module.BlackSite.Config.Loc.BlackSitePleaseIncreaseYourDeviceLevel, Module.BlackSite.Config.Table.BlackSiteDevice[id].Name)
            })
          end
        end
      end
    end
    if not string.isempty(deviceUpgradeDataRow.QualityList) then
      local qualityList = string.split(deviceUpgradeDataRow.QualityList, ";")
      if #qualityList ~= 0 then
        for _, value in pairs(qualityList) do
          if not string.isempty(value) then
            local idAndLevel = string.split(value, ":")
            local id = tonumber(idAndLevel[1])
            local level = tonumber(idAndLevel[2])
            local merchantStruct = Server.ShopServer:GetMerchantStructByPid(id)
            local name = merchantStruct and merchantStruct.traderConfig and merchantStruct.traderConfig.TraderCenterType or "-"
            table.insert(self._blackSitePreconditions, {
              Type = BlackSiteDefine.EBlackSitePreconditionsType.QualityLevel,
              Text = StringUtil.Key2StrFormat(Module.BlackSite.Config.Loc.BlackSitePreconditionsQualityLevel, {CenterName = name, Level = level}),
              QualityId = id,
              QualityLevel = level,
              Tip = string.format(Module.BlackSite.Config.Loc.BlackSitePleaseIncreaseYourQualityLevel, name)
            })
          end
        end
      end
    end
    if not string.isempty(deviceUpgradeDataRow.TaskList) then
      local taskList = string.split(deviceUpgradeDataRow.TaskList, ",")
      if #taskList ~= 0 then
        for _, task in ipairs(taskList) do
          if not string.isempty(task) then
            local taskID = tonumber(task)
            table.insert(self._blackSitePreconditions, {
              Type = BlackSiteDefine.EBlackSitePreconditionsType.Task,
              TaskID = taskID
            })
          end
        end
      end
    end
  end
end

function BlackSiteDevice:ProofreadUpgradeEndTime()
  local maxTime = Facade.ClockManager:GetLocalTimestamp() + (self.time or 0)
  if maxTime < self.upgradeEndTime then
    self.upgradeEndTime = maxTime
  end
end

function BlackSiteDevice:GetBShowInMain()
  return self.bShowInMain
end

function BlackSiteDevice:CheckIsUpgrading()
  return self.upgradeEndTime ~= 0
end

function BlackSiteDevice:GetLevel()
  return self.level
end

function BlackSiteDevice:GetType()
  return self.type
end

function BlackSiteDevice:GetLittleIconPath()
  if self.littleIconPath then
    return self.littleIconPath
  end
  self.littleIconPath = FSoftObjectPath()
  self.littleIconPath:SetPath("PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_SafeRoom3D_Icon_0005.CommonHall_SafeRoom3D_Icon_0005'")
  return self.littleIconPath
end

function BlackSiteDevice:GetShowInStrategicSelection()
  return self.showInStrategicSelection
end

function BlackSiteDevice:GetDeviceId()
  return self.deviceId
end

function BlackSiteDevice:GetUpgradeEndTime()
  return self.upgradeEndTime
end

function BlackSiteDevice:GetUpgradeTotalTime()
  return self.time or 0
end

function BlackSiteDevice:GetName()
  return self.name or "--"
end

function BlackSiteDevice:GetBigIconPath()
  return self.bigIconPath
end

function BlackSiteDevice:GetDescription()
  return self.description
end

function BlackSiteDevice:IsMaxLevel()
  return self.level == self.maxLevel
end

function BlackSiteDevice:GetMinLevel()
  return #self:GetLevelUnlockGainDescriptionList(1) == 0 and 2 or 1
end

function BlackSiteDevice:GetMaxLevel()
  return self.maxLevel
end

function BlackSiteDevice:GetNextLevel()
  return self.nextLevel
end

function BlackSiteDevice:CreateUpgradeTimer()
  if self:CheckIsUpgrading() then
    if self.tickHandle then
      self:ReleaseTimer()
    end
    local remainTime = TimeUtil.GetLocalRemainTime2Seconds(self.upgradeEndTime)
    if remainTime < 1 then
      remainTime = 1
    end
    self.tickHandle = Timer:NewIns(remainTime)
    self.tickHandle:AddListener(self.ReqAndFireDeviceUpgradeSuccessEvent, self)
    self.tickHandle:Start()
  elseif self.tickHandle then
    Module.Reward:OpenSafehouseLevelUpRewardPanel(self.deviceId)
    Module.BlackSite.Config.Events.evtDeviceUpgradeSuccess:Invoke(self.deviceId)
    self:ReleaseTimer()
    self:CheckIsUnlockAuction()
    self:CheckIsWarehouseUpgradeSuccess()
  end
end

function BlackSiteDevice:ReqAndFireDeviceUpgradeSuccessEvent()
  Server.BlackSiteServer:BlackSiteGetInfoReq(self.deviceId, function(res)
    self:ReleaseReqTimer()
    if res == 0 then
      Module.BlackSite.Config.Events.evtBlackSiteGetInfoSuccess:Invoke(self.deviceId)
    else
      Module.BlackSite.Config.Events.evtBlackSiteGetInfoFail:Invoke()
    end
  end)
  self:ReleaseReqTimer()
  self.reqTickHandle = Timer:NewIns(2)
  self.reqTickHandle:AddListener(function()
    Module.BlackSite.Config.Events.evtBlackSiteGetInfoFail:Invoke()
  end, self)
  self.reqTickHandle:Start()
end

function BlackSiteDevice:ReqUpgrade()
  Server.BlackSiteServer:BlackSiteUpgradeReq(self.deviceId, function(result)
    if self.reqUpgradeTickHandle then
      self.reqUpgradeTickHandle:Release()
      self.reqUpgradeTickHandle = nil
    end
    if result == 0 then
      Module.BlackSite.Config.Events.evtBlackSiteDeviceStartUpgrade:Invoke(self.deviceId)
    else
      Module.CommonTips:ShowSimpleTip(Module.BlackSite.Config.Loc.BlackSiteReqFail)
    end
  end)
  self.reqUpgradeTickHandle = Timer:NewIns(2)
  self.reqUpgradeTickHandle:AddListener(self.ReqAndFireDeviceUpgradeSuccessEvent, self)
  self.reqUpgradeTickHandle:Start()
end

function BlackSiteDevice:ReceiveAward()
  Server.BlackSiteServer:BlackSiteReceiveAwardReq(self.deviceId, function(res)
    if self._receiveAwardTickHandle then
      self._receiveAwardTickHandle:Release()
      self._receiveAwardTickHandle = nil
    end
    if res == 0 then
      local product = self.produceList[self.formulaId]:GetProductList()
      self.produceList[self.formulaId]:ReTime()
      self.formulaId = 0
      Module.Reward:OpenRewardPanel(Module.BlackSite.Config.Loc.BlackSiteReceiveAward, nil, {
        Module.BlackSite.Field:GetItemBase(product[1].Id, product[1].Num)
      })
      Module.BlackSite.Config.Events.evtBlackSiteReceiveAwardSuccess:Invoke(self.deviceId)
      Server.BlackSiteServer.Events.evtBlackSiteProductionLineStatusChangeNotificationRedDotUpdate:Invoke()
    elseif res ~= Err.DepositSpaceNotEnough then
      Module.CommonTips:ShowSimpleTip(Module.BlackSite.Config.Loc.BlackSiteReqFail)
    end
  end)
  self._receiveAwardTickHandle = Timer:NewIns(2)
  self._receiveAwardTickHandle:AddListener(self.ReqAndFireDeviceUpgradeSuccessEvent, self)
  self._receiveAwardTickHandle:Start()
end

function BlackSiteDevice:ReleaseTimer()
  self.tickHandle:Release()
  self.tickHandle = nil
end

function BlackSiteDevice:ReleaseReqTimer()
  if self.reqTickHandle then
    self.reqTickHandle:Release()
    self.reqTickHandle = nil
  end
end

function BlackSiteDevice:IsPreconditionsEnough()
  for _, value in pairs(self._blackSitePreconditions) do
    if value.Type == BlackSiteDefine.EBlackSitePreconditionsType.SeasonLevel then
      if Server.RoleInfoServer.seasonLevel < value.SeasonLevel then
        return false
      end
    elseif value.Type == BlackSiteDefine.EBlackSitePreconditionsType.DeviceLevel then
      local deviceData = Server.BlackSiteServer:GetDeviceData(value.DeviceId)
      if not deviceData or deviceData:GetLevel() < value.DeviceLevel then
        return false
      end
    elseif value.Type == BlackSiteDefine.EBlackSitePreconditionsType.QualityLevel then
      local merchantStruct = Server.ShopServer:GetMerchantStructByPid(value.QualityId)
      if not merchantStruct then
        return false
      end
      local pretigeData = merchantStruct:GetPrestigeData()
      if not (pretigeData and pretigeData.level) or pretigeData.level < value.QualityLevel then
        return false
      end
    else
      local questInfo = Server.QuestServer:GetQuestInfoById(value.TaskID)
      if not (questInfo and questInfo.state) or questInfo.state < QuestState.Completed then
        return false
      end
    end
  end
  return true
end

function BlackSiteDevice:IsSeasonLevelEnough()
  if self:IsMaxLevel() or not self._blackSitePreconditions then
    return false
  end
  for _, value in pairs(self._blackSitePreconditions) do
    if value.Type == BlackSiteDefine.EBlackSitePreconditionsType.SeasonLevel then
      return value.SeasonLevel <= Server.RoleInfoServer.seasonLevel
    end
  end
  logerror("azhengzheng:Can't find season level!")
  return false
end

function BlackSiteDevice:IsMaterialsEnough()
  for _, value in pairs(self.materialList) do
    if Server.InventoryServer:GetItemNumById(value.Id) < value.Num then
      return false
    end
  end
  return true
end

function BlackSiteDevice:IsMoneyEnough()
  return self.needCurrencyInfo and self.needCurrencyInfo.Num <= Server.InventoryServer:GetPlayerCurrencyNum(MapCurrencyId2ClientType[self.needCurrencyInfo.Id])
end

function BlackSiteDevice:GetCanProduce()
  return self.canProduce
end

function BlackSiteDevice:GetPreconditions()
  return self._blackSitePreconditions
end

function BlackSiteDevice:GetMaterials()
  return self.materialList
end

function BlackSiteDevice:GetMoney()
  return self.needCurrencyInfo
end

function BlackSiteDevice:GetLevelProductList(level)
  return self.levelProductList[level] or self:CacheLevelProductList(level)
end

function BlackSiteDevice:CacheLevelProductList(level)
  local set = {}
  self.levelProductList[level] = {}
  local levelProduceList = self:GetLevelProduceList(level)
  for _, produce in ipairs(levelProduceList) do
    local productList = produce:GetProductList()
    for _, product in pairs(productList) do
      if not set[product.Id] then
        set[product.Id] = true
        table.insert(self.levelProductList[level], {
          Id = product.Id,
          time = produce:GetTime(),
          produce = produce
        })
      end
    end
  end
  return self.levelProductList[level]
end

function BlackSiteDevice:GetMaxLevelProductList()
  return self.maxLevelProductList or self:CahceMaxLevelProductList()
end

function BlackSiteDevice:CahceMaxLevelProductList()
  local set = {}
  self.maxLevelProductList = {}
  for key = 1, self.maxLevel do
    local levelProductList = self:GetLevelProductList(key)
    for _, value in pairs(levelProductList) do
      if not set[value.Id] then
        set[value.Id] = true
        table.insert(self.maxLevelProductList, value.Id)
      end
    end
  end
  return self.maxLevelProductList
end

function BlackSiteDevice:GetLevelDescriptionAndIconPath(level)
  if self.unlockGainIconPathList[level] then
    return self.unlockGainIconPathList[level], self.unlockGainDescriptionList[level]
  end
  return self:CacheLevelDescriptionAndIconPath(level)
end

function BlackSiteDevice:CacheLevelDescriptionAndIconPath(level)
  local deviceUpgradeDataRow = Server.BlackSiteServer:GetDeviceUpgradeDataRow(self.deviceId, level)
  self.unlockGainIconPathList[level] = {}
  self.unlockGainDescriptionList[level] = {}
  do return self.unlockGainIconPathList[level], self.unlockGainDescriptionList[level] end
  local iconPathList = string.split(deviceUpgradeDataRow.IconPath, ";")
  for _, value in pairs(iconPathList) do
    if not string.isempty(value) then
      table.insert(self.unlockGainIconPathList[level], value)
    end
  end
  local descriptionList = string.split(deviceUpgradeDataRow.Description, ";")
  for _, value in pairs(descriptionList) do
    if not string.isempty(value) then
      table.insert(self.unlockGainDescriptionList[level], value)
    end
  end
  return self.unlockGainIconPathList[level], self.unlockGainDescriptionList[level]
end

function BlackSiteDevice:GetLevelUnlockGainDescriptionList(level)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return {}
  end
  if not self.levelUnlockGainDescripitonList[level] then
    local deviceUpgradeDataRow = Server.BlackSiteServer:GetDeviceUpgradeDataRow(self.deviceId, level)
    if not deviceUpgradeDataRow then
      return {}
    end
    self.levelUnlockGainDescripitonList[level] = {}
    local descriptionList = string.split(deviceUpgradeDataRow.Description, ";")
    for _, value in pairs(descriptionList) do
      if not string.isempty(value) then
        local descriptionDataRow = Facade.TableManager:GetRowByKey("SafeHouse/SafeHouseDescription", value)
        if descriptionDataRow then
          local levelUnlockGainDescripiton = {}
          levelUnlockGainDescripiton.Description = descriptionDataRow.Description
          levelUnlockGainDescripiton.StartValue = descriptionDataRow.StartValue
          levelUnlockGainDescripiton.EndValue = descriptionDataRow.EndValue
          levelUnlockGainDescripiton.IconPath = descriptionDataRow.IconPath
          table.insert(self.levelUnlockGainDescripitonList[level], levelUnlockGainDescripiton)
        else
          Module.BlackSite:OutputLog("Please check" .. value .. " is exist")
        end
      end
    end
  end
  return self.levelUnlockGainDescripitonList[level]
end

function BlackSiteDevice:_OnCultureChanged()
  self:LoadUpgradeCondition(true)
  Module.BlackSite.Config.Events.evtBlackSiteCultureChangedFinish:Invoke(self.deviceId)
end

function BlackSiteDevice:GetProduceLine()
  return self.produceList[self.formulaId]
end

function BlackSiteDevice:GetProduceList()
  return self.produceList
end

function BlackSiteDevice:StartProduce(formulaId, proto)
  self.formulaId = formulaId
  self.produceList[self.formulaId]:UpdateProto(proto)
  Module.BlackSite.Config.Events.evtBlackSiteStartProduce:Invoke(self.deviceId)
end

function BlackSiteDevice:StopProduce()
  self.produceList[self.formulaId]:ReTime()
  self.formulaId = 0
end

function BlackSiteDevice:GetLevelProduceList(level)
  return self.levelProduceList[level] or self:CacheLevelProduceList(level)
end

function BlackSiteDevice:CacheLevelProduceList(level)
  self.levelProduceList[level] = {}
  local deviceFormulaDataRow = Server.BlackSiteServer:GetDeviceFormulaDataRow(self.deviceId, level)
  if deviceFormulaDataRow then
    for _, formula in pairs(deviceFormulaDataRow) do
      table.insert(self.levelProduceList[level], Module.BlackSite.Field:GetAllProduceList(formula))
    end
  end
  if #self.levelProduceList[level] > 1 then
    table.sort(self.levelProduceList[level], function(produceA, produceB)
      return produceA.defaultSort < produceB.defaultSort
    end)
  end
  return self.levelProduceList[level]
end

function BlackSiteDevice:GetMaxLevelProduceList()
  return self.maxLevelProduceList or self:CacheMaxLevelProduceList()
end

function BlackSiteDevice:CacheMaxLevelProduceList()
  self.maxLevelProduceList = {}
  for level = 1, self.maxLevel do
    local levelProduceList = self:GetLevelProduceList(level)
    for _, produce in pairs(levelProduceList) do
      table.insert(self.maxLevelProduceList, produce)
    end
  end
  return self.maxLevelProduceList
end

function BlackSiteDevice:CheckIsUnlockAuction()
  local deviceUpgradeDataRow = Server.BlackSiteServer:GetDeviceUpgradeDataRow(self.deviceId, self.level)
  if deviceUpgradeDataRow and not string.isempty(deviceUpgradeDataRow.UnlockSystemList) then
    local unlockSystemList = string.split(deviceUpgradeDataRow.UnlockSystemList, ";")
    for _, value in pairs(unlockSystemList) do
      if not string.isempty(value) then
        local unlockSystem = string.split(value, ":")
        if unlockSystem[1] == "14" then
          Server.BlackSiteServer.Events.evtBlackSiteUpgradeSuccess2Auction:Invoke(tonumber(unlockSystem[2]))
          break
        elseif unlockSystem[1] == "15" then
          Server.BlackSiteServer.Events.evtBlackSiteUpgradeSuccess2Warehouse:Invoke()
          break
        end
      end
    end
  end
end

function BlackSiteDevice:CheckIsWarehouseUpgradeSuccess()
  if self.deviceId == EBlackSiteDeviceName2Id.Warehouse then
    Server.BlackSiteServer.Events.evtBlackSiteUpgradeSuccess2Warehouse:Invoke()
  end
end

function BlackSiteDevice:DeviceUnlockNotificationRedDotUpdate()
  local userString = Facade.ConfigManager:GetUserString("BlackSiteDeviceNew" .. self.deviceId .. self.level)
  if not self:IsSeasonLevelEnough() or userString == "2" or userString == "3" then
    return
  end
  Facade.ConfigManager:SetUserString("BlackSiteDeviceNew" .. self.deviceId .. self.level, "1")
  Server.BlackSiteServer.Events.evtBlackSiteDeviceUnlockNotificationRedDotRefresh:Invoke(self.deviceId)
end

function BlackSiteDevice:CheckIfTheDeviceIsUnlocked(show)
  if Facade.ConfigManager:GetUserString("BlackSiteDeviceNew" .. self.deviceId .. self.level) == "1" then
    if show then
      Facade.ConfigManager:SetUserString("BlackSiteDeviceNew" .. self.deviceId .. self.level, "2")
      Server.BlackSiteServer.Events.evtBlackSiteDeviceUnlockNotificationRedDotRefresh:Invoke(self.deviceId)
    end
    return true
  end
  return false
end

function BlackSiteDevice:GetDescForUpgrade()
  return self.descForUpgrade
end

function BlackSiteDevice:CheckDeviceCanUpgrade()
  Server.BlackSiteServer.Events.evtBlackSiteDeviceUnlockNotificationRedDotRefresh:Invoke(self.deviceId)
end

function BlackSiteDevice:GetDeviceCanUpgrade()
  if self:CheckIsUpgrading() then
    return false
  end
  if self:IsMaxLevel() then
    return false
  end
  if not self:IsPreconditionsEnough() then
    return false
  end
  if not self:IsMaterialsEnough() then
    return false
  end
  if not self:IsMoneyEnough() then
    return false
  end
  return true
end

function BlackSiteDevice:ProduceLineIdleNotifyRedDotRefresh()
  if not self:GetCanProduce() then
    return
  end
  local curWeeks = Module.BlackSite.Field:GetCurWeeks()
  local userString = Facade.ConfigManager:GetUserString("ProduceLineIdle" .. self.deviceId .. curWeeks)
  if userString and userString ~= "1" then
    return
  end
  if self:GetLevel() == 0 then
    return
  end
  if self:GetProduceLine() then
    Facade.ConfigManager:SetUserString("ProduceLineIdle" .. self.deviceId .. curWeeks, "3")
    return
  end
  Facade.ConfigManager:SetUserString("ProduceLineIdle" .. self.deviceId .. curWeeks, "1")
  Server.BlackSiteServer.Events.evtBlackSiteProductionLineStatusChangeNotificationRedDotUpdate:Invoke(self.deviceId)
end

function BlackSiteDevice:CheckProduceLineIsIdle(show)
  if not self:GetCanProduce() then
    return false
  end
  local curWeeks = Module.BlackSite.Field:GetCurWeeks()
  local userString = Facade.ConfigManager:GetUserString("ProduceLineIdle" .. self.deviceId .. curWeeks)
  if userString == "1" or not userString and self:GetLevel() ~= 0 then
    if show then
      Facade.ConfigManager:SetUserString("ProduceLineIdle" .. self.deviceId .. curWeeks, "2")
      Server.BlackSiteServer.Events.evtBlackSiteProductionLineStatusChangeNotificationRedDotUpdate:Invoke(self.deviceId)
    end
    return true
  end
  return false
end

function BlackSiteDevice:SetUserProduceLineIdleString(string)
  Facade.ConfigManager:SetUserString("ProduceLineIdle" .. self.deviceId .. Module.BlackSite.Field:GetCurWeeks(), string)
end

function BlackSiteDevice:GetUserProduceLineIdleString()
  if self:GetLevel() == 0 then
    return
  end
  return Facade.ConfigManager:GetUserString("ProduceLineIdle" .. self.deviceId .. Module.BlackSite.Field:GetCurWeeks())
end

function BlackSiteDevice:SetMaterialList(upgradePropList)
  self.materialList = {}
  if not upgradePropList then
    return
  end
  for _, value in ipairs(upgradePropList) do
    local itemConfig = ItemConfigTool.GetItemConfigById(value.prop_id)
    if itemConfig then
      if itemConfig.IsCurrency then
        self.needCurrencyInfo = {
          Id = value.prop_id,
          Num = value.require_count
        }
      else
        table.insert(self.materialList, {
          Id = value.prop_id,
          Num = value.require_count - value.curr_count,
          currCount = value.curr_count,
          requireCount = value.require_count
        })
      end
    end
  end
end

function BlackSiteDevice:GetSortWeight()
  return EBlackSiteDeviceID2SortWeight[self.deviceId] or 0
end

return BlackSiteDevice
