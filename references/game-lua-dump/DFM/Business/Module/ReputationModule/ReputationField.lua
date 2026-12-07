-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReputationModule.ReputationField
-- Debug sources: @ReputationField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReputationField = {}

-- Original source @ReputationField.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationField][string:Ctor]
ReputationField.Ctor = function(self)
  self.BasicDataViewModel = BasicDataViewModel:NewIns()
  self.HistoryViewModel = HistoryViewModel:NewIns()
end

-- Original source @ReputationField.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationField][string:SetIsReputationVar]
ReputationField.SetIsReputationVar = function(self, bReputationVar)
end

-- Original source @ReputationField.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationField][string:SetMainPanel]
ReputationField.SetMainPanel = function(self, mainPanel)
end

-- Original source @ReputationField.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationField][string:GetMainPanel]
ReputationField.GetMainPanel = function(self)
end

-- Original source @ReputationField.lua, lines 55-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.ReputationField][string:OnDestroyField]
ReputationField.OnDestroyField = function(self)
  self.BasicDataViewModel:Release()
  self.BasicDataViewModel = nil
  self.HistoryViewModel:Release()
  self.HistoryViewModel = nil
end

return ReputationField
