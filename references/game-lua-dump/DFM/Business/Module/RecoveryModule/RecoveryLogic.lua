-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RecoveryModule.RecoveryLogic
-- Debug sources: @RecoveryLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RecoveryLogic = {}

-- Original source @RecoveryLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryLogic][string:ShowRecoveryPopWindowProcess]
RecoveryLogic.ShowRecoveryPopWindowProcess = function(...)
  Facade.UIManager:AsyncShowUI(UIName2ID.RecoveryPopWindow, RecoveryLogic.OnPopWindowCreateFinished)
end

-- Original source @RecoveryLogic.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryLogic][string:OnPopWindowCreateFinished]
RecoveryLogic.OnPopWindowCreateFinished = function(uiIns)
  Module.Recovery.Field:SetRecoveryPopWindow(uiIns)
end

-- Original source @RecoveryLogic.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryLogic][string:CloseRecoveryPopWindowProcess]
RecoveryLogic.CloseRecoveryPopWindowProcess = function()
  local mainPanel = Module.Recovery.Field:GetRecoveryPopWindow()
  if mainPanel then
    Facade.UIManager:CloseUI(mainPanel)
    Module.Recovery.Field:SetRecoveryPopWindow(nil)
  end
end

-- Original source @RecoveryLogic.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryLogic][string:GetLatestBatchInfoProcess]
RecoveryLogic.GetLatestBatchInfoProcess = function(self)
  return Module.Recovery.Field:GetLatestBatchInfo()
end

-- Original source @RecoveryLogic.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryLogic][string:SetLatestBatchInfoProcess]
RecoveryLogic.SetLatestBatchInfoProcess = function(self, batch)
  return Module.Recovery.Field:SetLastestBatchInfo(batch)
end

-- Original source @RecoveryLogic.lua, lines 37-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryLogic][string:GetTotalBatchAmountProcess]
RecoveryLogic.GetTotalBatchAmountProcess = function(self, batch)
  local gainTotal = 0
  local recoveredTotal = 0
  for index, changes in pairs(batch) do
    gainTotal = gainTotal + changes.money_paper
    recoveredTotal = recoveredTotal + changes.amount
  end
  return gainTotal, recoveredTotal
end

-- Original source @RecoveryLogic.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryLogic][string:HasBatchRecoveredAllProcess]
RecoveryLogic.HasBatchRecoveredAllProcess = function(self, batch)
  local lastRecover = batch[#batch]
  return lastRecover.recovery_amount == 0
end

-- Original source @RecoveryLogic.lua, lines 52-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryLogic][string:IfShowDefaultTips]
RecoveryLogic.IfShowDefaultTips = function(self, reason)
  local list = Module.Recovery.Config.TipsConfigTable
  if list then
    for index, value in pairs(list) do
      if reason == value.Channel and value.TipsEnable == true then
        return false
      end
    end
  end
  return true
end

return RecoveryLogic
