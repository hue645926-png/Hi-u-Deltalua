-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreparationModule.Logic.PreparationLogic
-- Debug sources: @PreparationLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreparationLogic = {}

-- Original source @PreparationLogic.lua, lines 9-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.Logic.PreparationLogic][string:ShowExitTeamConfirmProcess]
PreparationLogic.ShowExitTeamConfirmProcess = function(fOnConfirmCallbackIns, fOnCancelCallbackIns)
  local PreparationConfig = Module.Preparation.Config
  local confirmText = Server.TeamServer:IsInTeam() and PreparationConfig.Tips.ConfirmExitTeam or PreparationConfig.Tips.ConfirmExitMatch
  return Module.CommonTips:ShowConfirmWindow(confirmText, function()
    local function fExitCallback()
      Module.ArmedForce:ClearOutfitFlowFlag()
      
      Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.ExitTeamToLobby)
      logwarning("PreparationLogic.ShowExitTeamConfirmProcess 确认 先回到大厅，退队请求发送")
      if fOnConfirmCallbackIns then
        fOnConfirmCallbackIns()
      end
    end
    
    if Server.TeamServer:IsInTeam() then
      Server.TeamServer:ExitTeam(fExitCallback)
    else
      Server.TeamServer:SendCancelMatching(fExitCallback)
    end
  end, function()
    if fOnCancelCallbackIns then
      fOnCancelCallbackIns()
    end
    logwarning("PreparationLogic.ShowExitTeamConfirmProcess 取消 不退队")
  end, PreparationConfig.Tips.StayHere, PreparationConfig.Tips.ConfirmExit)
end

-- Original source @PreparationLogic.lua, lines 42-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.Logic.PreparationLogic][string:ForwardHeroFashionSuitTable]
PreparationLogic.ForwardHeroFashionSuitTable = function(tFashionSuitTable)
  logwarning("PreparationLogic.ForwardHeroFashionSuitTable 转发英雄选择数据给无缝入局模块")
  if UDFMIrisEnterSubsystem == nil then
    logerror("PreparationLogic.ForwardHeroFashionSuitTable DFMIrisEnterSubsystem not found")
    return false
  end
  for k, v in pairs(tFashionSuitTable) do
    if k == 1 then
      UDFMIrisEnterSubsystem:Get(GetWorld()):SetSelfFashionSuitID(v)
    else
      UDFMIrisEnterSubsystem:Get(GetWorld()):AddTeammatesFashionSuitID(v)
    end
  end
  return true
end

-- Original source @PreparationLogic.lua, lines 58-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.Logic.PreparationLogic][string:ForwardEquipmentData]
PreparationLogic.ForwardEquipmentData = function()
  logwarning("PreparationLogic.ForwardEquipmentData 转发装备数据给无缝入局模块")
  if UDFMIrisEnterSubsystem == nil then
    logerror("PreparationLogic.ForwardEquipmentData DFMIrisEnterSubsystem not found")
    return false
  end
  local targetSlot2Appear = {
    [ESlotType.BreastPlate] = true,
    [ESlotType.Bag] = true,
    [ESlotType.ChestHanging] = true
  }
  for slotType, _ in pairs(targetSlot2Appear) do
    local slot = Server.InventoryServer:GetSlot(slotType)
    local item = slot:GetEquipItem()
    if item then
      UDFMIrisEnterSubsystem:Get(GetWorld()):SetEquipmentData(0, item.id)
    end
  end
end

return PreparationLogic
