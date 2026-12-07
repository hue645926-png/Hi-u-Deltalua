-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @BlackSiteProductionLine.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BlackSiteProductionLine = {}

-- Original source @BlackSiteProductionLine.lua, lines 4-7.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:Ctor]
BlackSiteProductionLine.BlackSiteProductionLine_Ctor = function(self, data)
  self:ReTime()
  self:UpdateData(data)
end

-- Original source @BlackSiteProductionLine.lua, lines 9-40.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:UpdateData]
BlackSiteProductionLine.BlackSiteProductionLine_UpdateData = function(self, data)
  self.productList = {}
  self._realProductList = {}
  local splitProductList = string.split(data.ProductList, ";")
  for _, value in pairs(splitProductList) do
    if not string.isempty(value) then
      local splitValue = string.split(value, ":")
      table.insert(self.productList, {
        Id = tonumber(splitValue[1]),
        Num = tonumber(splitValue[2])
      })
    end
  end
  self.time = data.Time
  self.formulaId = data.Id
  self.defaultSort = data.DefaultSort or 0
  self.deviceId = data.DeviceId
  self.level = data.Level
  self.replacedId = data.ReplacedId
  self.startTimeLimit, self.startTimeLimitString = self:_CalculateTimestamp(data.StartTime)
  self.endTimeLimit, self.endTimeLimitString = self:_CalculateTimestamp(data.EndTime)
  self.unlockSystemList = data.UnlockSystemList or ""
  self.materialList = {}
  local splitMaterialList = string.split(data.MaterialList, ";")
  for _, value in ipairs(splitMaterialList) do
    if not string.isempty(value) then
      local splitValue = string.split(value, ":")
      table.insert(self.materialList, {
        Id = tonumber(splitValue[1]),
        Num = tonumber(splitValue[2])
      })
    end
  end
  self:AttemptToCreateATimertoProductionCompletion()
end

-- Original source @BlackSiteProductionLine.lua, lines 42-54.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:UpdateProto]
BlackSiteProductionLine.BlackSiteProductionLine_UpdateProto = function(self, proto)
  local maxTime = Facade.ClockManager:GetLocalTimestamp() + self.time
  self.startTime = proto.start_time
  self.endTime = maxTime < proto.end_time and maxTime or proto.end_time
  self._realProductList = {}
  for _, value in ipairs(proto.products) do
    table.insert(self._realProductList, {
      Id = value.prop_id,
      Num = value.num
    })
  end
  self:AttemptToCreateATimertoProductionCompletion()
end

-- Original source @BlackSiteProductionLine.lua, lines 56-60.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:ReTime]
BlackSiteProductionLine.BlackSiteProductionLine_ReTime = function(self)
  self.startTime = 0
  self.endTime = 0
  self._realProductList = {}
end

-- Original source @BlackSiteProductionLine.lua, lines 62-65.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetProdeceLineState]
BlackSiteProductionLine.BlackSiteProductionLine_GetProdeceLineState = function(self)
  self.serverTimestamp = Facade.ClockManager:GetLocalTimestamp()
  return self.endTime == 0 and BlackSiteDefine.EBlackSiteProduceLineState.Normal or self.endTime < self.serverTimestamp and BlackSiteDefine.EBlackSiteProduceLineState.Complete or BlackSiteDefine.EBlackSiteProduceLineState.Producing
end

-- Original source @BlackSiteProductionLine.lua, lines 67-69.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetProductList]
BlackSiteProductionLine.BlackSiteProductionLine_GetProductList = function(self)
  return #self._realProductList == 0 and self.productList or self._realProductList
end

-- Original source @BlackSiteProductionLine.lua, lines 71-74.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetRemainTime]
BlackSiteProductionLine.BlackSiteProductionLine_GetRemainTime = function(self)
  self.remainTime = self.endTime - self.serverTimestamp
  return self.remainTime
end

-- Original source @BlackSiteProductionLine.lua, lines 76-78.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetSchedule]
BlackSiteProductionLine.BlackSiteProductionLine_GetSchedule = function(self)
  return 1 - self.remainTime / self.time
end

-- Original source @BlackSiteProductionLine.lua, lines 80-82.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetFormulaId]
BlackSiteProductionLine.BlackSiteProductionLine_GetFormulaId = function(self)
  return self.formulaId
end

-- Original source @BlackSiteProductionLine.lua, lines 84-86.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetMaterialList]
BlackSiteProductionLine.BlackSiteProductionLine_GetMaterialList = function(self)
  return self.materialList
end

-- Original source @BlackSiteProductionLine.lua, lines 88-90.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:CheckIsOccupy]
BlackSiteProductionLine.BlackSiteProductionLine_CheckIsOccupy = function(self)
  return Server.BlackSiteServer:GetDeviceData(self.deviceId):GetProduceLine()
end

-- Original source @BlackSiteProductionLine.lua, lines 92-94.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetTime]
BlackSiteProductionLine.BlackSiteProductionLine_GetTime = function(self)
  return self.time
end

-- Original source @BlackSiteProductionLine.lua, lines 96-98.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetReplacedId]
BlackSiteProductionLine.BlackSiteProductionLine_GetReplacedId = function(self)
  return self.replacedId or 0
end

-- Original source @BlackSiteProductionLine.lua, lines 100-118.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:ProduceReq]
BlackSiteProductionLine.BlackSiteProductionLine_ProduceReq = function(self)
  Server.BlackSiteServer:BlackSiteProduceReq(self.deviceId, self.formulaId, Module.GCloudSDK:GetTpnsToken(), function(res)
    self:ReleaseTimer()
    if res ~= 0 then
      if self:CheckWithinTheTimeFrame() then
        Module.CommonTips:ShowSimpleTip(Module.BlackSite.Config.Loc.BlackSiteReqFail)
      else
        Module.CommonTips:ShowSimpleTip(Module.BlackSite.Config.Loc.BlackSiteNotWithinTheTimeFrameTip)
        Module.BlackSite.Config.Events.evtBlackSiteNotWithinTheTimeFrame:Invoke()
      end
    end
  end)
  self:RegisterTimer()
end

-- Original source @BlackSiteProductionLine.lua, lines 120-122.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:ReqFail]
BlackSiteProductionLine.BlackSiteProductionLine_ReqFail = function(self)
  Server.BlackSiteServer:GetDeviceData(self.deviceId):ReqAndFireDeviceUpgradeSuccessEvent()
end

-- Original source @BlackSiteProductionLine.lua, lines 124-126.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:ReceiveAward]
BlackSiteProductionLine.BlackSiteProductionLine_ReceiveAward = function(self)
  Server.BlackSiteServer:GetDeviceData(self.deviceId):ReceiveAward()
end

-- Original source @BlackSiteProductionLine.lua, lines 128-142.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:StopProduce]
BlackSiteProductionLine.BlackSiteProductionLine_StopProduce = function(self)
  Server.BlackSiteServer:BlackSiteProduceTerminateReq(self.deviceId, function(res)
    self:ReleaseTimer()
    if res == 0 then
      Module.BlackSite.Config.Events.evtBlackSiteStopProduce:Invoke()
      Module.CommonTips:ShowSimpleTip(string.format(Module.BlackSite.Config.Loc.BlackSiteStopProduce, Module.BlackSite.Field:GetItemBase(self.productList[1].Id).name))
    else
      Module.CommonTips:ShowSimpleTip(Module.BlackSite.Config.Loc.BlackSiteReqFail)
    end
  end)
  self:RegisterTimer()
end

-- Original source @BlackSiteProductionLine.lua, lines 144-149.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:ReleaseTimer]
BlackSiteProductionLine.BlackSiteProductionLine_ReleaseTimer = function(self)
  if self.tickHandle then
    self.tickHandle:Release()
    self.tickHandle = nil
  end
end

-- Original source @BlackSiteProductionLine.lua, lines 151-155.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:RegisterTimer]
BlackSiteProductionLine.BlackSiteProductionLine_RegisterTimer = function(self)
  self.tickHandle = Timer:NewIns(2)
  self.tickHandle:AddListener(self.ReqFail, self)
  self.tickHandle:Start()
end

-- Original source @BlackSiteProductionLine.lua, lines 157-164.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:IsMaterialEnough]
BlackSiteProductionLine.BlackSiteProductionLine_IsMaterialEnough = function(self)
  for _, material in pairs(self.materialList) do
    if Server.InventoryServer:GetItemNumById(material.Id) < material.Num then
      return false
    end
  end
  return true
end

-- Original source @BlackSiteProductionLine.lua, lines 166-168.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetLevel]
BlackSiteProductionLine.BlackSiteProductionLine_GetLevel = function(self)
  return self.level
end

-- Original source @BlackSiteProductionLine.lua, lines 170-180.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:AttemptToCreateATimertoProductionCompletion]
BlackSiteProductionLine.BlackSiteProductionLine_AttemptToCreateATimertoProductionCompletion = function(self)
  self:ReleaseProductionCompletionTimer()
  local prodeceLineState = self:GetProdeceLineState()
  if prodeceLineState == BlackSiteDefine.EBlackSiteProduceLineState.Producing then
    self:CreateProductionCompletionTimer()
  elseif prodeceLineState == BlackSiteDefine.EBlackSiteProduceLineState.Complete then
    Server.BlackSiteServer.Events.evtBlackSiteProductionLineStatusChangeNotificationRedDotUpdate:Invoke()
  end
end

-- Original source @BlackSiteProductionLine.lua, lines 182-191.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:CreateProductionCompletionTimer]
BlackSiteProductionLine.BlackSiteProductionLine_CreateProductionCompletionTimer = function(self)
  self._productionCompletionTimerHandle = Timer:NewIns(self:GetRemainTime())
  self._productionCompletionTimerHandle:AddListener(self.AttemptToCreateATimertoProductionCompletion, self)
  self._productionCompletionTimerHandle:Start()
  self._timerCheckHandle = Timer:NewIns(60, 0)
  self._timerCheckHandle:AddListener(self._CheckTimerStatus, self)
  self._timerCheckHandle:Start()
end

-- Original source @BlackSiteProductionLine.lua, lines 193-202.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:_CheckTimerStatus]
BlackSiteProductionLine.BlackSiteProductionLine_CheckTimerStatus = function(self)
  if not self._productionCompletionTimerHandle or not self._productionCompletionTimerHandle:GetIsEnabled() then
    self:ReleaseProductionCompletionTimer()
    if self:GetProdeceLineState() == BlackSiteDefine.EBlackSiteProduceLineState.Producing then
      self:CreateProductionCompletionTimer()
    end
  end
end

-- Original source @BlackSiteProductionLine.lua, lines 204-214.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:ReleaseProductionCompletionTimer]
BlackSiteProductionLine.BlackSiteProductionLine_ReleaseProductionCompletionTimer = function(self)
  if self._productionCompletionTimerHandle then
    self._productionCompletionTimerHandle:Release()
    self._productionCompletionTimerHandle = nil
  end
  if self._timerCheckHandle then
    self._timerCheckHandle:Release()
    self._timerCheckHandle = nil
  end
end

-- Original source @BlackSiteProductionLine.lua, lines 216-218.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetDeviceId]
BlackSiteProductionLine.BlackSiteProductionLine_GetDeviceId = function(self)
  return self.deviceId
end

-- Original source @BlackSiteProductionLine.lua, lines 220-222.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:OnClose]
BlackSiteProductionLine.BlackSiteProductionLine_OnClose = function(self)
  self:ReleaseProductionCompletionTimer()
end

-- Original source @BlackSiteProductionLine.lua, lines 224-248.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:_CalculateTimestamp]
BlackSiteProductionLine.BlackSiteProductionLine_CalculateTimestamp = function(self, time)
  if not time then
    return 0
  end
  if type(time) == "string" then
    if time == "" or time == "-1" then
      return 0
    end
    local _, timestamp = TimeUtil.GetTimeStampFromString(time)
    if timestamp == 0 then
      return 0
    end
    return timestamp, TimeUtil.TransTimestamp2MMDDHHMMAUCTIONStr(timestamp)
  end
  if time == 0 then
    return 0
  end
  return time, TimeUtil.TransTimestamp2MMDDHHMMAUCTIONStr(time)
end

-- Original source @BlackSiteProductionLine.lua, lines 250-252.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:CheckIsLimitedTimeProduction]
BlackSiteProductionLine.BlackSiteProductionLine_CheckIsLimitedTimeProduction = function(self)
  return self.startTimeLimit ~= 0 or self.endTimeLimit ~= 0
end

-- Original source @BlackSiteProductionLine.lua, lines 254-256.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetStartTimeLimitString]
BlackSiteProductionLine.BlackSiteProductionLine_GetStartTimeLimitString = function(self)
  return self.startTimeLimitString or Module.BlackSite.Config.Loc.BlackSiteNoLimit
end

-- Original source @BlackSiteProductionLine.lua, lines 258-260.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetEndTimeLimitString]
BlackSiteProductionLine.BlackSiteProductionLine_GetEndTimeLimitString = function(self)
  return self.endTimeLimitString or Module.BlackSite.Config.Loc.BlackSiteNoLimit
end

-- Original source @BlackSiteProductionLine.lua, lines 262-265.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:CheckWithinTheTimeFrame]
BlackSiteProductionLine.BlackSiteProductionLine_CheckWithinTheTimeFrame = function(self)
  local localTimestamp = Facade.ClockManager:GetLocalTimestamp()
  return localTimestamp >= self.startTimeLimit and (self.endTimeLimit == 0 or localTimestamp <= self.endTimeLimit)
end

-- Original source @BlackSiteProductionLine.lua, lines 267-269.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:CheckIsExclusiveToTheLeaderFormula]
BlackSiteProductionLine.BlackSiteProductionLine_CheckIsExclusiveToTheLeaderFormula = function(self)
  return self.unlockSystemList ~= ""
end

-- Original source @BlackSiteProductionLine.lua, lines 271-285.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:CheckExclusiveToTheLeaderFormulaCanProduce]
BlackSiteProductionLine.BlackSiteProductionLine_CheckExclusiveToTheLeaderFormulaCanProduce = function(self)
  local unlockSystem = string.split(self.unlockSystemList, ":")
  if not (unlockSystem and unlockSystem[1]) or not unlockSystem[2] then
    return false
  end
  local bossLevel = Server.RebornGrowthLineServer:GetBossLevelById(tonumber(unlockSystem[1]))
  if not bossLevel or bossLevel < tonumber(unlockSystem[2]) then
    return false
  end
  return true
end

-- Original source @BlackSiteProductionLine.lua, lines 287-302.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetUnlockSystemTip]
BlackSiteProductionLine.BlackSiteProductionLine_GetUnlockSystemTip = function(self)
  local unlockSystem = string.split(self.unlockSystemList, ":")
  if not (unlockSystem and unlockSystem[1]) or not unlockSystem[2] then
    return "--"
  end
  local bossSaeedLevelRow = Module.RebornGrowthLine:GetBossSaeedLevelRow(tonumber(unlockSystem[2]))
  if not bossSaeedLevelRow or not bossSaeedLevelRow.MajorPhaseDesc then
    return "--"
  end
  return StringUtil.Key2StrFormat(Module.BlackSite.Config.Loc.BlackSiteLeaderFormulaUnlockTipTxt, {
    playingMethodName = BlackSiteLeaderID2PlayingMethodName[tonumber(unlockSystem[1])],
    rankName = bossSaeedLevelRow.MajorPhaseDesc
  })
end

-- Original source @BlackSiteProductionLine.lua, lines 305-325.
-- First live path: PRIMARY._G[string:BlackSiteProductionLine][string:GetProduceItemExpiredType]
BlackSiteProductionLine.BlackSiteProductionLine_GetProduceItemExpiredType = function(self)
  local productList = self:GetProductList()
  local item = Module.BlackSite.Field:GetItemBase(productList[1].Id)
  local isExpiredItem, expireTime = item:IsExpiredItem()
  if not isExpiredItem then
    return BlackSiteDefine.EBlackSiteProduceItemExpiredType.None
  end
  local localTimestamp = Facade.ClockManager:GetLocalTimestamp()
  if expireTime <= localTimestamp then
    return BlackSiteDefine.EBlackSiteProduceItemExpiredType.Expired
  end
  if expireTime <= localTimestamp + self.time then
    return BlackSiteDefine.EBlackSiteProduceItemExpiredType.ProduceFinishExpired
  end
  return BlackSiteDefine.EBlackSiteProduceItemExpiredType.None
end

return BlackSiteProductionLine
