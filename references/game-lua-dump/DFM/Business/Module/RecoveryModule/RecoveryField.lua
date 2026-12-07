-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RecoveryModule.RecoveryField
-- Debug sources: @RecoveryField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RecoveryField = {}

-- Original source @RecoveryField.lua, lines 11-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryField][string:Ctor]
RecoveryField.Ctor = function(self)
  self._recoveryPopWindow = nil
  self._popTabIndex = 0
  self._cacheBatchInfo = nil
end

-- Original source @RecoveryField.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryField][string:SetPopTabIndex]
RecoveryField.SetPopTabIndex = function(self, index)
  self._popTabIndex = index
end

-- Original source @RecoveryField.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryField][string:GetPopTabIndex]
RecoveryField.GetPopTabIndex = function(self)
  return self._popTabIndex
end

-- Original source @RecoveryField.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryField][string:SetRecoveryPopWindow]
RecoveryField.SetRecoveryPopWindow = function(self, popWindow)
  self._recoveryPopWindow = popWindow
end

-- Original source @RecoveryField.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryField][string:GetRecoveryPopWindow]
RecoveryField.GetRecoveryPopWindow = function(self)
  return self._recoveryPopWindow
end

-- Original source @RecoveryField.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryField][string:SetLastestBatchInfo]
RecoveryField.SetLastestBatchInfo = function(self, batchInfo)
  self._cacheBatchInfo = batchInfo
end

-- Original source @RecoveryField.lua, lines 42-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryField][string:GetLatestBatchInfo]
RecoveryField.GetLatestBatchInfo = function(self)
  local res = self._cacheBatchInfo
  self._cacheBatchInfo = nil
  return res
end

-- Original source @RecoveryField.lua, lines 62-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecoveryModule.RecoveryField][string:OnDestroyField]
RecoveryField.OnDestroyField = function(self)
end

return RecoveryField
