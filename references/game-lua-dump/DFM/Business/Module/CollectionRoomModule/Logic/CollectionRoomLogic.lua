-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic
-- Debug sources: @CollectionRoomLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomLogic = {}

-- Original source @CollectionRoomLogic.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic][string:_OnGameFlowChangeEnter].<upvalue:getField>
CollectionRoomLogic.OnGameFlowChangeEnter = function()
  return Module.CollectionRoom.Field
end

-- Original source @CollectionRoomLogic.lua, lines 44-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic][string:_BindEvents]
CollectionRoomLogic.BindEvents = function()
  loginfo("CollectionRoomLogic._BindEvents")
  CollectionRoomLogic._1PLogicBindEvents()
  CollectionRoomLogic._SceneLogicBindEvents()
  CollectionRoomLogic._UILogicBindEvents()
  CollectionRoomLogic._ProcedureLogicBindEvents()
end

-- Original source @CollectionRoomLogic.lua, lines 52-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic][string:_UnBindEvents]
CollectionRoomLogic.UnBindEvents = function()
  loginfo("CollectionRoomLogic._UnBindEvents")
  CollectionRoomLogic._1PLogicUnBindEvents()
  CollectionRoomLogic._SceneLogicUnBindEvents()
  CollectionRoomLogic._UILogicUnBindEvents()
  CollectionRoomLogic._ProcedureLogicUnBindEvents()
end

-- Original source @CollectionRoomLogic.lua, lines 60-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic][string:_OnGameFlowChangeEnter]
CollectionRoomLogic.OnGameFlowChangeEnter__L60_68 = function(gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    getField():LoadDataTable()
    CollectionRoomLogic._BindEvents()
    if CollectionRoomLogic.IsNeedToClearMemory() then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "ModularWeapon.SafeHouseModularWeaponActorPoolSize 0", nil)
    end
  end
end

-- Original source @CollectionRoomLogic.lua, lines 70-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic][string:_OnGameFlowChangeLeave]
CollectionRoomLogic.OnGameFlowChangeLeave = function(gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    CollectionRoomLogic._UnBindEvents()
  end
  if ItemOperaTool.bIsInCollectionRoom then
    CollectionRoomLogic.LeaveCollectionRoom(ECollectionRoomLeaveFrom.SwitchGameFlow, true)
  end
end

-- Original source @CollectionRoomLogic.lua, lines 79-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic][string:_OnSubStageChangeEnter]
CollectionRoomLogic.OnSubStageChangeEnter = function(curSubStageType)
  loginfo("CollectionRoomLogic._OnSubStageChangeEnter", curSubStageType)
  if curSubStageType == ESubStage.CollectionRoom then
    CollectionRoomLogic._OnEnterCollectionRoomSubStage()
  end
end

-- Original source @CollectionRoomLogic.lua, lines 86-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic][string:_OnSubStageChangeLeave]
CollectionRoomLogic.OnSubStageChangeLeave = function(preSubStageType)
  loginfo("CollectionRoomLogic._OnSubStageChangeLeave", preSubStageType)
  if preSubStageType == ESubStage.CollectionRoom then
    CollectionRoomLogic._OnLeaveCollectionRoomSubStage()
  end
end

-- Original source @CollectionRoomLogic.lua, lines 93-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic][string:_OnEnterCollectionRoomSubStage]
CollectionRoomLogic.OnEnterCollectionRoomSubStage = function()
  loginfo("CollectionRoomLogic._OnEnterCollectionRoomSubStage")
  CollectionRoomLogic._OnStateChange(true, nil, nil)
end

-- Original source @CollectionRoomLogic.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic][string:_OnLeaveCollectionRoomSubStage]
CollectionRoomLogic.OnLeaveCollectionRoomSubStage = function()
  loginfo("CollectionRoomLogic._OnLeaveCollectionRoomSubStage")
  CollectionRoomLogic._OnStateChange(false, nil, nil)
end

-- Original source @CollectionRoomLogic.lua, lines 104-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic][string:_OnStateChange]
CollectionRoomLogic.OnStateChange = function(bInSubStage, bInScene, bShowMainPanel)
  local stateChanged = {}
  stateChanged[1] = bInSubStage ~= nil
  stateChanged[2] = bInScene ~= nil
  stateChanged[3] = bShowMainPanel ~= nil
  if bInSubStage == nil then
    bInSubStage = Facade.GameFlowManager:GetCurrentSubStage() == ESubStage.CollectionRoom
  end
  bInScene = setdefault(bInScene, ItemOperaTool.bIsInCollectionRoom)
  bShowMainPanel = setdefault(bShowMainPanel, getField().mainPanel ~= nil)
  loginfo("CollectionRoomLogic._OnStateChange", bInSubStage, bInScene, bShowMainPanel)
  local stateArray = {
    bInSubStage,
    bInScene,
    bShowMainPanel
  }
  CollectionRoomLogic._OnStateChange_1P(stateChanged, stateArray)
  CollectionRoomLogic._OnStateChange_Scene(stateChanged, stateArray)
  CollectionRoomLogic._OnStateChange_UI(stateChanged, stateArray)
  CollectionRoomLogic._OnStateChange_Procedure(stateChanged, stateArray)
  CollectionRoomLogic.SetIsIn3DScene(stateArray)
end

return CollectionRoomLogic
