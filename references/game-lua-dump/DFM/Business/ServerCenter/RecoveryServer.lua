-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.RecoveryServer
-- Debug sources: @RecoveryServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RecoveryServer = {}

-- Original source @RecoveryServer.lua, lines 10-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:Ctor]
RecoveryServer.Ctor = function(self)
  self._recoveryLevel = 0
  self._recoveryRate = 0
  self._recoveryAmount = 0
  self._old_amount = 0
  self._recoveryHistory = {}
  self.Events = {
    evtUpdateRecoveryAmount = LuaEvent:NewIns("RecoveryServer.evtUpdateRecoveryAmount"),
    evtSumbitedRecoverySuccess = LuaEvent:NewIns("RecoveryServer.evtSumbitedRecoverySuccess")
  }
end

-- Original source @RecoveryServer.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:OnInitServer]
RecoveryServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSDepositChangeNtf", self._OnCSDepositChangeNtf, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtRecoveryAmountUpdate, self._OnUpatedRecoveryAmount, self)
end

-- Original source @RecoveryServer.lua, lines 28-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:FetchServerData]
RecoveryServer.FetchServerData = function(self, callback)
  if self._lastFetchTime then
    local currentTime = os.time() * 1000
    if currentTime - self._lastFetchTime > 1000 then
      loginfo("RecoveryServer: new Fetch")
      self._lastFetchTime = currentTime
      self:GetRecoveryInfoReq(callback)
    else
      loginfo("RecoveryServer: callback but no fetch")
      if callback then
        callback()
      end
    end
  else
    self._lastFetchTime = os.time() * 1000
    self:GetRecoveryInfoReq(callback)
  end
end

-- Original source @RecoveryServer.lua, lines 47-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:OnDestoryServer]
RecoveryServer.OnDestoryServer = function(self)
end

-- Original source @RecoveryServer.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:OnLoadingLogin2Frontend]
RecoveryServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:GetRecoveryInfoReq()
end

-- Original source @RecoveryServer.lua, lines 59-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:OnLoadingFrontend2Game]
RecoveryServer.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @RecoveryServer.lua, lines 63-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:_OnCSDepositChangeNtf]
RecoveryServer.OnCSDepositChangeNtf = function(self, ntf)
  local recovery = ntf.deposit_change.recovery_amount_changes
  if recovery ~= nil and recovery.amount ~= 0 then
    for _, changes in pairs(recovery) do
      self._recoveryLevel = changes.recovery_level
      self._recoveryRate = changes.recovery_rate
      self._recoveryAmount = changes.recovery_amount
      self._old_amount = changes.old_amount
      loginfo("RecoveryServer: Ntf Updated: Recovery Level: ", self._recoveryLevel, "RecoveryRate: ", self._recoveryRate, "RecoveryAmount: ", self._recoveryAmount, "Old Amount: ", self._old_amount)
      self.Events.evtUpdateRecoveryAmount:Invoke(changes, changes.recovery_amount == 0)
    end
  end
end

-- Original source @RecoveryServer.lua, lines 80-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:GetRecoveryInfoReq]
RecoveryServer.GetRecoveryInfoReq = function(self, callback)
  local function onRes(res)
    if res.result == 0 then
      self._recoveryLevel = res.recovery_level
      
      self._recoveryRate = res.recovery_rate
      self._recoveryAmount = res.recovery_amount
      self._recoveryHistory = res.history_list
      loginfo("RecoveryServer: Fetch ServerData Updated: Recovery Level: ", self._recoveryLevel, "RecoveryRate: ", self._recoveryRate, "RecoveryAmount: ", self._recoveryAmount)
    end
    if callback then
      callback()
    end
  end

  local req = pb.CSDepositGetRecoveryAmountReq:New()
  req:Request(onRes)
end

-- Original source @RecoveryServer.lua, lines 101-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:SubmitRecoveryReq]
RecoveryServer.SubmitRecoveryReq = function(self, amount)
  local function callback(res)
    if res.result == 0 then
      for _, changes in pairs(res.deposit_change.recovery_amount_changes) do
        self._recoveryAmount = changes.recovery_amount
        
        loginfo("Updated RecoveryAmount: ", self._recoveryAmount)
        self.Events.evtSumbitedRecoverySuccess:Invoke(changes, changes.recovery_amount == 0)
      end
    end
  end

  local req = pb.CSDepositActiveRecoveryAmountReq:New()
  req.money_paper = amount
  req:Request(callback)
end

-- Original source @RecoveryServer.lua, lines 118-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:_OnUpatedRecoveryAmount]
RecoveryServer.OnUpatedRecoveryAmount = function(self, amount)
  self._recoveryAmount = amount
  loginfo("RecoveryServer: _OnUpatedRecoveryAmount")
end

-- Original source @RecoveryServer.lua, lines 123-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:IsInRecoveryState]
RecoveryServer.IsInRecoveryState = function(self, bNeedToCheckLast)
  if self._recoveryAmount > 0 then
    return true
  elseif bNeedToCheckLast ~= nil and bNeedToCheckLast == true then
    if 0 < self._old_amount then
      self._old_amount = 0
      loginfo("RecoveryServer: Clear Old Amount: ", self._old_amount)
      return true
    else
      return false
    end
  else
    return false
  end
end

-- Original source @RecoveryServer.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:GetRecoveryLevel]
RecoveryServer.GetRecoveryLevel = function(self)
  return self._recoveryLevel
end

-- Original source @RecoveryServer.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:GetRecoveryRate]
RecoveryServer.GetRecoveryRate = function(self)
  return self._recoveryRate
end

-- Original source @RecoveryServer.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:GetRecoveryAmount]
RecoveryServer.GetRecoveryAmount = function(self)
  return self._recoveryAmount
end

-- Original source @RecoveryServer.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RecoveryServer][string:GetRecoveryHistory]
RecoveryServer.GetRecoveryHistory = function(self)
  return self._recoveryHistory
end

return RecoveryServer
