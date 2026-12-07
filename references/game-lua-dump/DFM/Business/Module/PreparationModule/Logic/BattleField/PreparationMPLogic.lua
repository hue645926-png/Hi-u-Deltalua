-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreparationModule.Logic.BattleField.PreparationMPLogic
-- Debug sources: @PreparationMPLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreparationMPLogic = {}

-- Original source @PreparationMPLogic.lua, lines 9-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.Logic.BattleField.PreparationMPLogic][string:GetCurCarryToRoomBagIdProcess]
PreparationMPLogic.GetCurCarryToRoomBagIdProcess = function()
  if not bNewSingleBagLogic then
    local curMPArmId = Server.ArmedForceServer:GetMPArmedForceId()
    local curExpertId = Server.ArmedForceServer:GetMPCurTempExpertId()
    local curCarryToRoomPageIdx = Server.ArmedForceServer:GetMPCurTempPageIdx() or Server.ArmedForceServer:GetMPDefaultPageIdx()
    local mpBagId = Server.ArmedForceServer:GenMPBagId(curMPArmId, curCarryToRoomPageIdx, curExpertId)
    logwarning("[ ArmedForce MP ]------------------------GetCurCarryToRoomBagIdProcess 当前带入匹配局内背包页id:", mpBagId)
    return mpBagId
  else
    local curMPArmId = Server.ArmedForceServer:GetMPArmedForceId()
    local curExpertId = Server.ArmedForceServer:GetMPCurTempExpertId()
    local curCarryToRoomPageIdx = Server.ArmedForceServer:GetMPCurTempPageIdx() or Server.ArmedForceServer:GetMPDefaultPageIdx()
    local mpBagId = Server.ArmedForceServer:GenMPBagId(curMPArmId, curCarryToRoomPageIdx, curExpertId)
    logwarning("[ ArmedForce MP ]------------------------GetCurCarryToRoomBagIdProcess 当前带入匹配局内背包页id:", mpBagId)
    return mpBagId
  end
end

return PreparationMPLogic
