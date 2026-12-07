-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @IrisSafeHouseGameFlowLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseGameFlowLogic = {}

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 32-34.
-- First live path: PRIMARY._G[string:SetNewMainFlow_MS24]
IrisSafeHouseGameFlowLogic.SetNewMainFlow_MS24 = function(bNew)
  bNewMainFlow = bNew
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 41-43.
-- First live path: PRIMARY.debug.registry[number:20419].<upvalue:log>
IrisSafeHouseGameFlowLogic.log = function(...)
  loginfo("IrisSafeHouseGameFlowLogic", ...)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 266-290.
-- First live path: PRIMARY.debug.registry[number:20419]
IrisSafeHouseGameFlowLogic.IrisSafeHouseGameFlowLogic = function(actor)
  log("OnTODActorBeginPlay", actor)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 292-295.
-- First live path: PRIMARY.debug.registry[number:20917]
IrisSafeHouseGameFlowLogic.IrisSafeHouseGameFlowLogic__L292_295 = function(self, quality)
  log("OnQualityApplied", quality)
  IrisSafeHouseSubStageLogic.CheckAppliedQualityChange(quality)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 303-313.
-- First live path: PRIMARY.debug.registry[number:20378]
IrisSafeHouseGameFlowLogic.IrisSafeHouseGameFlowLogic__L303_313 = function()
  LightUtil.SetMiniWorld(false)
  GetWorld().WorldComposition:SetWorldCompositionStreamingEnable(true)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if localCtrl and localCtrl.ChangeTouchControlMode then
    localCtrl:ChangeTouchControlMode(true)
  end
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 374-403.
-- First live path: PRIMARY.debug.registry[number:20019]
IrisSafeHouseGameFlowLogic.IrisSafeHouseGameFlowLogic__L374_403 = function(NewStage, OldStage)
  loginfo("IrisSafeHouseGameFlowLogic._OnIrisEnterStageChange", "NewStage", NewStage, "OldStage", OldStage)
  if NewStage == 10 then
    logwarning("seamlessEntryFail")
  elseif NewStage == 6 then
    Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.StartMatchToGame_Seamless)
  end
end

return IrisSafeHouseGameFlowLogic
