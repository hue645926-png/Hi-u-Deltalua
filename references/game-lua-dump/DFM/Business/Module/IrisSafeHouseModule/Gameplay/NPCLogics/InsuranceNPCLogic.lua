-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.InsuranceNPCLogic
-- Debug sources: @InsuranceNPCLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InsuranceNPCLogic = {}

-- Original source @InsuranceNPCLogic.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.InsuranceNPCLogic][string:OnBeginPlay]
InsuranceNPCLogic.OnBeginPlay = function(handle)
end

-- Original source @InsuranceNPCLogic.lua, lines 22-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.InsuranceNPCLogic][string:OnEndPlay]
InsuranceNPCLogic.OnEndPlay = function()
end

-- Original source @InsuranceNPCLogic.lua, lines 28-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.InsuranceNPCLogic][string:SwitchInsuranceFlag]
InsuranceNPCLogic.SwitchInsuranceFlag = function(state)
  logwarning("[darc] InsuranceNPCLogic.SwitchInsuranceFlag", state)
  state = setdefault(state, false)
  local markerHandler = Logic.GetDeployPointPanelHandler()
  if markerHandler == nil then
    return
  end
end

-- Original source @InsuranceNPCLogic.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.InsuranceNPCLogic][string:AsyncCheckHasNewBatch]
InsuranceNPCLogic.AsyncCheckHasNewBatch = function()
  return Server.InsuranceServer:SendGetHasNewBatchReq_Promise():Then(Logic.SwitchInsuranceFlag)
end

-- Original source @InsuranceNPCLogic.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.InsuranceNPCLogic][string:OnNPCInteract]
InsuranceNPCLogic.OnNPCInteract = function(handle)
  logwarning("[darc] InsuranceNPCLogic.OnNPCInteract")
end

-- Original source @InsuranceNPCLogic.lua, lines 46-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.InsuranceNPCLogic][string:AddMarker]
InsuranceNPCLogic.AddMarker = function(self, DeployPointPanel)
  local markInit = FMarkInit()
  markInit.TargetActor = self:GetOwner()
  markInit.Controller = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  local features = markInit.Features
  features:Add(EMarkFeature.Update3DDis)
  features:Add(EMarkFeature.UpdateScreenPos)
  features:Add(EMarkFeature.UpdateScreenPosFromTargetActor)
  features:Add(EMarkFeature.UpdateSizeOnDis)
  markInit.Features = features
  self._marker = DeployPointPanel:AddMark("SafeHouseNPCMarker", markInit)
  self._marker:Init(self)
end

-- Original source @InsuranceNPCLogic.lua, lines 60-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.InsuranceNPCLogic][string:RemoveMarker]
InsuranceNPCLogic.RemoveMarker = function(self, DeployPointPanel)
  if self._marker then
    DeployPointPanel:RemoveMark(self._marker)
  end
end

return InsuranceNPCLogic
