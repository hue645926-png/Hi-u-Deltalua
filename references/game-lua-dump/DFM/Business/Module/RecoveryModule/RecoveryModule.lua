-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RecoveryModule.RecoveryModule
-- Debug sources: @RecoveryModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RecoveryModule = {}

-- Original source @RecoveryModule.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryModule][string:Ctor]
RecoveryModule.Ctor = function(self)
end

-- Original source @RecoveryModule.lua, lines 19-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryModule][string:OnInitModule]
RecoveryModule.OnInitModule = function(self)
  self:AddLuaEvent(Server.RecoveryServer.Events.evtUpdateRecoveryAmount, self._OnUpdateRecoveryAmount, self)
  self._recoveryBatch = {}
end

-- Original source @RecoveryModule.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryModule][string:OnDestroyModule]
RecoveryModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @RecoveryModule.lua, lines 31-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryModule][string:_OnUpdateRecoveryAmount]
RecoveryModule.OnUpdateRecoveryAmount = function(self, changes, bHasRecoverAll)
  local function batchOverFunc()
    local gain, recovered = RecoveryLogic:GetTotalBatchAmountProcess(self._recoveryBatch)
    
    local iconRtStr = " <dfmrichtext type=\"img\" id=\"bankNote\" align=\"0\"/>"
    if RecoveryLogic:IfShowDefaultTips(changes.reason) then
      Module.Recovery:ClearBatchInfo()
      if 0 < recovered then
        Module.CommonTips:ShowSimpleTip(string.format(ServerTipCode.RecoveryMessage, recovered), 4)
      end
    elseif changes.reason == ePropChangeReason.DepositActiveRecoveryAmount then
      Module.Recovery:ClearBatchInfo()
    else
      Module.Recovery.Field:SetLastestBatchInfo(self._recoveryBatch)
    end
    if changes.reason == ePropChangeReason.MallSvrSell then
      Module.Recovery:ClearBatchInfo()
      if bHasRecoverAll then
        Module.CommonTips:ShowSimpleTip(string.format(ServerTipCode.SellSuccessRecoveryAll, iconRtStr, gain, iconRtStr, recovered))
      else
        Module.CommonTips:ShowSimpleTip(string.format(ServerTipCode.SellSuccessRecovery, iconRtStr, gain, iconRtStr, recovered))
      end
    end
    Module.Recovery.Config.Events.evtUpdateRecoveryBatch:Invoke(self._recoveryBatch)
    self._recoveryBatch = {}
    self._TipsTimer:Stop()
    self._TipsTimer:Release()
    self._TipsTimer = nil
  end

  if self._TipsTimer then
    self._TipsTimer:Reset()
  else
    self._TipsTimer = Timer:NewIns(0.5, 1)
    self._TipsTimer:AddListener(batchOverFunc, self)
    self._TipsTimer:Start()
  end
  self._recoveryBatch = setdefault(self._recoveryBatch, {})
  table.insert(self._recoveryBatch, changes)
end

-- Original source @RecoveryModule.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryModule][string:ShowRecoveryPopWindow]
RecoveryModule.ShowRecoveryPopWindow = function(self, ...)
  return RecoveryLogic.ShowRecoveryPopWindowProcess(...)
end

-- Original source @RecoveryModule.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryModule][string:CloseRecoveryPopWindow]
RecoveryModule.CloseRecoveryPopWindow = function(self)
  return RecoveryLogic.CloseRecoveryPopWindowProcess()
end

-- Original source @RecoveryModule.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryModule][string:GetLatestBatchInfo]
RecoveryModule.GetLatestBatchInfo = function(self)
  return RecoveryLogic:GetLatestBatchInfoProcess()
end

-- Original source @RecoveryModule.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryModule][string:ClearBatchInfo]
RecoveryModule.ClearBatchInfo = function(self)
  RecoveryLogic.SetLatestBatchInfoProcess(nil)
end

-- Original source @RecoveryModule.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryModule][string:GetTotalBatchAmount]
RecoveryModule.GetTotalBatchAmount = function(self, batchInfo)
  return RecoveryLogic:GetTotalBatchAmountProcess(batchInfo)
end

-- Original source @RecoveryModule.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryModule][string:HasBatchRecoveredAll]
RecoveryModule.HasBatchRecoveredAll = function(self, batchInfo)
  return RecoveryLogic:HasBatchRecoveredAllProcess(batchInfo)
end

return RecoveryModule
