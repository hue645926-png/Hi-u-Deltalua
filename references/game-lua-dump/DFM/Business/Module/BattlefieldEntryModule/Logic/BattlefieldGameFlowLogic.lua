-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldGameFlowLogic
-- Debug sources: @BattlefieldGameFlowLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlefieldGameFlowLogic = {}

-- Original source @BattlefieldGameFlowLogic.lua, lines 9-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldGameFlowLogic][string:EnterBattlefield]
BattlefieldGameFlowLogic.EnterBattlefield = function()
  Facade.ProtoManager:AddNtfListener("CSPrepareJoinMatchNtf", BattlefieldGameFlowLogic._OnCSPrepareJoinMatchNtf)
end

-- Original source @BattlefieldGameFlowLogic.lua, lines 23-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldGameFlowLogic][string:_OnCSPrepareJoinMatchNtf]
BattlefieldGameFlowLogic.OnCSPrepareJoinMatchNtf = function()
  logwarning("BattlefieldGameFlowLogic._OnCSPrepareJoinMatchNtf")
end

-- Original source @BattlefieldGameFlowLogic.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldGameFlowLogic][string:ExitBattlefield]
BattlefieldGameFlowLogic.ExitBattlefield = function()
  Facade.ProtoManager:RemoveNtfListener("CSPrepareJoinMatchNtf", BattlefieldGameFlowLogic._OnCSPrepareJoinMatchNtf)
end

return BattlefieldGameFlowLogic
