-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InGameModule.Logic.InGameGameFlowLogic
-- Debug sources: @InGameGameFlowLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InGameGameFlowLogic = {}

-- Original source @InGameGameFlowLogic.lua, lines 13-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.Logic.InGameGameFlowLogic][string:EnterGameFlow]
InGameGameFlowLogic.EnterGameFlow = function()
  Facade.UIManager.Events.evtStackUIChanged:AddListener(InGameGameFlowLogic.OnStackViewChanged_View)
  LuaGlobalEvents.evtStageChangeLeave:AddListener(InGameGameFlowLogic._OnLeaveSubStage)
  LuaGlobalEvents.evtStageChangeEnter:AddListener(InGameGameFlowLogic._OnEnterSubStage)
  Module.Hall:GetStateInfo()
  Facade.ProtoManager:AddNtfListener("CSPlayerJoinMatchNtf", InGameGameFlowLogic._OnPlayerJoinMatchNtf)
  if DFHD_LUA == 1 then
    if not Facade.UIManager:IsFrameRootAvailable() then
      Facade.UIManager:InitUILayers()
    end
    Module.CommonBar:ShowTopBar()
    if DFHD_LUA == 1 then
      Module.CommonBar:ShowBottomBar()
    end
  end
end

-- Original source @InGameGameFlowLogic.lua, lines 38-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.Logic.InGameGameFlowLogic][string:LeaveGameFlow]
InGameGameFlowLogic.LeaveGameFlow = function()
  Facade.UIManager.Events.evtStackUIChanged:RemoveListener(InGameGameFlowLogic.OnStackViewChanged_View)
  LuaGlobalEvents.evtStageChangeLeave:RemoveListener(InGameGameFlowLogic._OnLeaveSubStage)
  LuaGlobalEvents.evtStageChangeEnter:RemoveListener(InGameGameFlowLogic._OnEnterSubStage)
  Facade.ProtoManager:RemoveNtfListener("CSPlayerJoinMatchNtf", InGameGameFlowLogic._OnPlayerJoinMatchNtf)
end

-- Original source @InGameGameFlowLogic.lua, lines 45-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.Logic.InGameGameFlowLogic][string:OnStackViewChanged_View]
InGameGameFlowLogic.OnStackViewChanged_View = function()
  if Facade.UIManager:GetStackUICount() == 0 then
    Facade.GameFlowManager:EnterSubStage(ESubStage.InGame)
    local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
    if baseHud and baseHud:IsUseNewHudFramework() then
      baseHud:RemoveHudOrState("GHS_GlobalHideAllHUD", false, false)
    else
      local hudStateManager = UE.HUDStateManager.Get(GetWorld())
      if hudStateManager then
        hudStateManager:RemoveState(UE.GameHUDSate.GHS_GlobalHideAllHUD, false)
      end
    end
  else
    local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
    if baseHud and baseHud:IsUseNewHudFramework() then
      baseHud:AddHudOrState("GHS_GlobalHideAllHUD", nil, false)
    else
      local hudStateManager = UE.HUDStateManager.Get(GetWorld())
      if hudStateManager then
        hudStateManager:AddState(UE.GameHUDSate.GHS_GlobalHideAllHUD, false)
      end
    end
  end
end

-- Original source @InGameGameFlowLogic.lua, lines 76-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.Logic.InGameGameFlowLogic][string:_OnPlayerJoinMatchNtf]
InGameGameFlowLogic.OnPlayerJoinMatchNtf = function(ntf)
  loginfo("InGameGameFlowLogic._OnPlayerJoinMatchNtf()")
  if Module.Settlement:GetInSettlementing() then
    logwarning("in settlementing!!!")
    return
  end
end

-- Original source @InGameGameFlowLogic.lua, lines 85-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.Logic.InGameGameFlowLogic][string:_OnEnterSubStage]
InGameGameFlowLogic.OnEnterSubStage = function(nextStageType)
  local bIsHallMain = nextStageType == ESubStage.HallMain
  local bIsSendBoxMap = nextStageType == ESubStage.SandBoxMap
  if bIsHallMain or bIsSendBoxMap then
    InGameSubStageLogic.OnLeaveGameSubStageProcess()
  end
end

-- Original source @InGameGameFlowLogic.lua, lines 93-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.Logic.InGameGameFlowLogic][string:_OnLeaveSubStage]
InGameGameFlowLogic.OnLeaveSubStage = function(preStageType)
  local bIsHallMain = preStageType == ESubStage.HallMain
  local bIsSendBoxMap = preStageType == ESubStage.SandBoxMap
  if bIsHallMain or bIsSendBoxMap then
    InGameSubStageLogic.OnEnterGameSubStageProcess()
  end
end

return InGameGameFlowLogic
