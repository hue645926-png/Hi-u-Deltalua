-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @BlackSiteDevice.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BlackSiteDevice = {}

-- Original source @BlackSiteDevice.lua, lines 8-24.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:Ctor]
BlackSiteDevice.BlackSiteDevice_Ctor = function(self, proto)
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

-- Original source @BlackSiteDevice.lua, lines 26-63.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:UpdateProto]
BlackSiteDevice.BlackSiteDevice_UpdateProto = function(self, proto)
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

-- Original source @BlackSiteDevice.lua, lines 65-88.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:InitProduceList]
BlackSiteDevice.BlackSiteDevice_InitProduceList = function(self, serverCall)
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

-- Original source @BlackSiteDevice.lua, lines 90-103.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:BindDataTable]
BlackSiteDevice.BlackSiteDevice_BindDataTable = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 105-184.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:LoadUpgradeCondition]
BlackSiteDevice.BlackSiteDevice_LoadUpgradeCondition = function(self, serverCall)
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

-- Original source @BlackSiteDevice.lua, lines 186-191.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:ProofreadUpgradeEndTime]
BlackSiteDevice.BlackSiteDevice_ProofreadUpgradeEndTime = function(self)
  local maxTime = Facade.ClockManager:GetLocalTimestamp() + (self.time or 0)
  if maxTime < self.upgradeEndTime then
    self.upgradeEndTime = maxTime
  end
end

-- Original source @BlackSiteDevice.lua, lines 193-195.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetBShowInMain]
BlackSiteDevice.BlackSiteDevice_GetBShowInMain = function(self)
  return self.bShowInMain
end

-- Original source @BlackSiteDevice.lua, lines 197-199.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CheckIsUpgrading]
BlackSiteDevice.BlackSiteDevice_CheckIsUpgrading = function(self)
  return self.upgradeEndTime ~= 0
end

-- Original source @BlackSiteDevice.lua, lines 201-203.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetLevel]
BlackSiteDevice.BlackSiteDevice_GetLevel = function(self)
  return self.level
end

-- Original source @BlackSiteDevice.lua, lines 205-207.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetType]
BlackSiteDevice.BlackSiteDevice_GetType = function(self)
  return self.type
end

-- Original source @BlackSiteDevice.lua, lines 209-218.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetLittleIconPath]
BlackSiteDevice.BlackSiteDevice_GetLittleIconPath = function(self)
  if self.littleIconPath then
    return self.littleIconPath
  end
  self.littleIconPath = FSoftObjectPath()
  self.littleIconPath:SetPath("PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_SafeRoom3D_Icon_0005.CommonHall_SafeRoom3D_Icon_0005'")
  return self.littleIconPath
end

-- Original source @BlackSiteDevice.lua, lines 220-222.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetShowInStrategicSelection]
BlackSiteDevice.BlackSiteDevice_GetShowInStrategicSelection = function(self)
  return self.showInStrategicSelection
end

-- Original source @BlackSiteDevice.lua, lines 224-226.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetDeviceId]
BlackSiteDevice.BlackSiteDevice_GetDeviceId = function(self)
  return self.deviceId
end

-- Original source @BlackSiteDevice.lua, lines 228-230.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetUpgradeEndTime]
BlackSiteDevice.BlackSiteDevice_GetUpgradeEndTime = function(self)
  return self.upgradeEndTime
end

-- Original source @BlackSiteDevice.lua, lines 232-234.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetUpgradeTotalTime]
BlackSiteDevice.BlackSiteDevice_GetUpgradeTotalTime = function(self)
  return self.time or 0
end

-- Original source @BlackSiteDevice.lua, lines 236-239.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetName]
BlackSiteDevice.BlackSiteDevice_GetName = function(self)
  return self.name or "--"
end

-- Original source @BlackSiteDevice.lua, lines 241-243.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetBigIconPath]
BlackSiteDevice.BlackSiteDevice_GetBigIconPath = function(self)
  return self.bigIconPath
end

-- Original source @BlackSiteDevice.lua, lines 245-247.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetDescription]
BlackSiteDevice.BlackSiteDevice_GetDescription = function(self)
  return self.description
end

-- Original source @BlackSiteDevice.lua, lines 249-251.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:IsMaxLevel]
BlackSiteDevice.BlackSiteDevice_IsMaxLevel = function(self)
  return self.level == self.maxLevel
end

-- Original source @BlackSiteDevice.lua, lines 253-255.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetMinLevel]
BlackSiteDevice.BlackSiteDevice_GetMinLevel = function(self)
  return #self:GetLevelUnlockGainDescriptionList(1) == 0 and 2 or 1
end

-- Original source @BlackSiteDevice.lua, lines 257-259.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetMaxLevel]
BlackSiteDevice.BlackSiteDevice_GetMaxLevel = function(self)
  return self.maxLevel
end

-- Original source @BlackSiteDevice.lua, lines 261-263.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetNextLevel]
BlackSiteDevice.BlackSiteDevice_GetNextLevel = function(self)
  return self.nextLevel
end

-- Original source @BlackSiteDevice.lua, lines 265-289.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CreateUpgradeTimer]
BlackSiteDevice.BlackSiteDevice_CreateUpgradeTimer = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 291-313.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:ReqAndFireDeviceUpgradeSuccessEvent]
BlackSiteDevice.BlackSiteDevice_ReqAndFireDeviceUpgradeSuccessEvent = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 315-334.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:ReqUpgrade]
BlackSiteDevice.BlackSiteDevice_ReqUpgrade = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 336-363.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:ReceiveAward]
BlackSiteDevice.BlackSiteDevice_ReceiveAward = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 365-368.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:ReleaseTimer]
BlackSiteDevice.BlackSiteDevice_ReleaseTimer = function(self)
  self.tickHandle:Release()
  self.tickHandle = nil
end

-- Original source @BlackSiteDevice.lua, lines 370-375.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:ReleaseReqTimer]
BlackSiteDevice.BlackSiteDevice_ReleaseReqTimer = function(self)
  if self.reqTickHandle then
    self.reqTickHandle:Release()
    self.reqTickHandle = nil
  end
end

-- Original source @BlackSiteDevice.lua, lines 377-410.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:IsPreconditionsEnough]
BlackSiteDevice.BlackSiteDevice_IsPreconditionsEnough = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 412-425.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:IsSeasonLevelEnough]
BlackSiteDevice.BlackSiteDevice_IsSeasonLevelEnough = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 427-434.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:IsMaterialsEnough]
BlackSiteDevice.BlackSiteDevice_IsMaterialsEnough = function(self)
  for _, value in pairs(self.materialList) do
    if Server.InventoryServer:GetItemNumById(value.Id) < value.Num then
      return false
    end
  end
  return true
end

-- Original source @BlackSiteDevice.lua, lines 436-438.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:IsMoneyEnough]
BlackSiteDevice.BlackSiteDevice_IsMoneyEnough = function(self)
  return self.needCurrencyInfo and self.needCurrencyInfo.Num <= Server.InventoryServer:GetPlayerCurrencyNum(MapCurrencyId2ClientType[self.needCurrencyInfo.Id])
end

-- Original source @BlackSiteDevice.lua, lines 440-442.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetCanProduce]
BlackSiteDevice.BlackSiteDevice_GetCanProduce = function(self)
  return self.canProduce
end

-- Original source @BlackSiteDevice.lua, lines 444-446.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetPreconditions]
BlackSiteDevice.BlackSiteDevice_GetPreconditions = function(self)
  return self._blackSitePreconditions
end

-- Original source @BlackSiteDevice.lua, lines 448-450.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetMaterials]
BlackSiteDevice.BlackSiteDevice_GetMaterials = function(self)
  return self.materialList
end

-- Original source @BlackSiteDevice.lua, lines 452-454.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetMoney]
BlackSiteDevice.BlackSiteDevice_GetMoney = function(self)
  return self.needCurrencyInfo
end

-- Original source @BlackSiteDevice.lua, lines 456-458.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetLevelProductList]
BlackSiteDevice.BlackSiteDevice_GetLevelProductList = function(self, level)
  return self.levelProductList[level] or self:CacheLevelProductList(level)
end

-- Original source @BlackSiteDevice.lua, lines 460-474.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CacheLevelProductList]
BlackSiteDevice.BlackSiteDevice_CacheLevelProductList = function(self, level)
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

-- Original source @BlackSiteDevice.lua, lines 476-478.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetMaxLevelProductList]
BlackSiteDevice.BlackSiteDevice_GetMaxLevelProductList = function(self)
  return self.maxLevelProductList or self:CahceMaxLevelProductList()
end

-- Original source @BlackSiteDevice.lua, lines 480-493.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CahceMaxLevelProductList]
BlackSiteDevice.BlackSiteDevice_CahceMaxLevelProductList = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 495-501.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetLevelDescriptionAndIconPath]
BlackSiteDevice.BlackSiteDevice_GetLevelDescriptionAndIconPath = function(self, level)
  if self.unlockGainIconPathList[level] then
    return self.unlockGainIconPathList[level], self.unlockGainDescriptionList[level]
  end
  return self:CacheLevelDescriptionAndIconPath(level)
end

-- Original source @BlackSiteDevice.lua, lines 503-525.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CacheLevelDescriptionAndIconPath]
BlackSiteDevice.BlackSiteDevice_CacheLevelDescriptionAndIconPath = function(self, level)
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

-- Original source @BlackSiteDevice.lua, lines 527-561.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetLevelUnlockGainDescriptionList]
BlackSiteDevice.BlackSiteDevice_GetLevelUnlockGainDescriptionList = function(self, level)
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

-- Original source @BlackSiteDevice.lua, lines 564-568.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:_OnCultureChanged]
BlackSiteDevice.BlackSiteDevice_OnCultureChanged = function(self)
  self:LoadUpgradeCondition(true)
  Module.BlackSite.Config.Events.evtBlackSiteCultureChangedFinish:Invoke(self.deviceId)
end

-- Original source @BlackSiteDevice.lua, lines 570-572.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetProduceLine]
BlackSiteDevice.BlackSiteDevice_GetProduceLine = function(self)
  return self.produceList[self.formulaId]
end

-- Original source @BlackSiteDevice.lua, lines 574-576.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetProduceList]
BlackSiteDevice.BlackSiteDevice_GetProduceList = function(self)
  return self.produceList
end

-- Original source @BlackSiteDevice.lua, lines 578-582.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:StartProduce]
BlackSiteDevice.BlackSiteDevice_StartProduce = function(self, formulaId, proto)
  self.formulaId = formulaId
  self.produceList[self.formulaId]:UpdateProto(proto)
  Module.BlackSite.Config.Events.evtBlackSiteStartProduce:Invoke(self.deviceId)
end

-- Original source @BlackSiteDevice.lua, lines 584-587.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:StopProduce]
BlackSiteDevice.BlackSiteDevice_StopProduce = function(self)
  self.produceList[self.formulaId]:ReTime()
  self.formulaId = 0
end

-- Original source @BlackSiteDevice.lua, lines 589-591.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetLevelProduceList]
BlackSiteDevice.BlackSiteDevice_GetLevelProduceList = function(self, level)
  return self.levelProduceList[level] or self:CacheLevelProduceList(level)
end

-- Original source @BlackSiteDevice.lua, lines 593-613.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CacheLevelProduceList]
BlackSiteDevice.BlackSiteDevice_CacheLevelProduceList = function(self, level)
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

-- Original source @BlackSiteDevice.lua, lines 615-617.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetMaxLevelProduceList]
BlackSiteDevice.BlackSiteDevice_GetMaxLevelProduceList = function(self)
  return self.maxLevelProduceList or self:CacheMaxLevelProduceList()
end

-- Original source @BlackSiteDevice.lua, lines 619-628.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CacheMaxLevelProduceList]
BlackSiteDevice.BlackSiteDevice_CacheMaxLevelProduceList = function(self)
  self.maxLevelProduceList = {}
  for level = 1, self.maxLevel do
    local levelProduceList = self:GetLevelProduceList(level)
    for _, produce in pairs(levelProduceList) do
      table.insert(self.maxLevelProduceList, produce)
    end
  end
  return self.maxLevelProduceList
end

-- Original source @BlackSiteDevice.lua, lines 631-649.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CheckIsUnlockAuction]
BlackSiteDevice.BlackSiteDevice_CheckIsUnlockAuction = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 651-655.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CheckIsWarehouseUpgradeSuccess]
BlackSiteDevice.BlackSiteDevice_CheckIsWarehouseUpgradeSuccess = function(self)
  if self.deviceId == EBlackSiteDeviceName2Id.Warehouse then
    Server.BlackSiteServer.Events.evtBlackSiteUpgradeSuccess2Warehouse:Invoke()
  end
end

-- Original source @BlackSiteDevice.lua, lines 657-666.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:DeviceUnlockNotificationRedDotUpdate]
BlackSiteDevice.BlackSiteDevice_DeviceUnlockNotificationRedDotUpdate = function(self)
  local userString = Facade.ConfigManager:GetUserString("BlackSiteDeviceNew" .. self.deviceId .. self.level)
  if not self:IsSeasonLevelEnough() or userString == "2" or userString == "3" then
    return
  end
  Facade.ConfigManager:SetUserString("BlackSiteDeviceNew" .. self.deviceId .. self.level, "1")
  Server.BlackSiteServer.Events.evtBlackSiteDeviceUnlockNotificationRedDotRefresh:Invoke(self.deviceId)
end

-- Original source @BlackSiteDevice.lua, lines 668-679.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CheckIfTheDeviceIsUnlocked]
BlackSiteDevice.BlackSiteDevice_CheckIfTheDeviceIsUnlocked = function(self, show)
  if Facade.ConfigManager:GetUserString("BlackSiteDeviceNew" .. self.deviceId .. self.level) == "1" then
    if show then
      Facade.ConfigManager:SetUserString("BlackSiteDeviceNew" .. self.deviceId .. self.level, "2")
      Server.BlackSiteServer.Events.evtBlackSiteDeviceUnlockNotificationRedDotRefresh:Invoke(self.deviceId)
    end
    return true
  end
  return false
end

-- Original source @BlackSiteDevice.lua, lines 681-683.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetDescForUpgrade]
BlackSiteDevice.BlackSiteDevice_GetDescForUpgrade = function(self)
  return self.descForUpgrade
end

-- Original source @BlackSiteDevice.lua, lines 685-687.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CheckDeviceCanUpgrade]
BlackSiteDevice.BlackSiteDevice_CheckDeviceCanUpgrade = function(self)
  Server.BlackSiteServer.Events.evtBlackSiteDeviceUnlockNotificationRedDotRefresh:Invoke(self.deviceId)
end

-- Original source @BlackSiteDevice.lua, lines 689-711.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetDeviceCanUpgrade]
BlackSiteDevice.BlackSiteDevice_GetDeviceCanUpgrade = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 713-737.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:ProduceLineIdleNotifyRedDotRefresh]
BlackSiteDevice.BlackSiteDevice_ProduceLineIdleNotifyRedDotRefresh = function(self)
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

-- Original source @BlackSiteDevice.lua, lines 739-757.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:CheckProduceLineIsIdle]
BlackSiteDevice.BlackSiteDevice_CheckProduceLineIsIdle = function(self, show)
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

-- Original source @BlackSiteDevice.lua, lines 759-761.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:SetUserProduceLineIdleString]
BlackSiteDevice.BlackSiteDevice_SetUserProduceLineIdleString = function(self, string)
  Facade.ConfigManager:SetUserString("ProduceLineIdle" .. self.deviceId .. Module.BlackSite.Field:GetCurWeeks(), string)
end

-- Original source @BlackSiteDevice.lua, lines 763-769.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetUserProduceLineIdleString]
BlackSiteDevice.BlackSiteDevice_GetUserProduceLineIdleString = function(self)
  if self:GetLevel() == 0 then
    return
  end
  return Facade.ConfigManager:GetUserString("ProduceLineIdle" .. self.deviceId .. Module.BlackSite.Field:GetCurWeeks())
end

-- Original source @BlackSiteDevice.lua, lines 771-789.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:SetMaterialList]
BlackSiteDevice.BlackSiteDevice_SetMaterialList = function(self, upgradePropList)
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

-- Original source @BlackSiteDevice.lua, lines 791-793.
-- First live path: PRIMARY._G[string:BlackSiteDevice][string:GetSortWeight]
BlackSiteDevice.BlackSiteDevice_GetSortWeight = function(self)
  return EBlackSiteDeviceID2SortWeight[self.deviceId] or 0
end

return BlackSiteDevice
