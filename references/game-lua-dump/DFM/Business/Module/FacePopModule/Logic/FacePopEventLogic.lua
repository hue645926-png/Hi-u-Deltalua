-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FacePopModule.Logic.FacePopEventLogic
-- Debug sources: @FacePopEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FacePopEventLogic = {}

-- Original source @FacePopEventLogic.lua, lines 12-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopEventLogic][string:BindEvents]
FacePopEventLogic.BindEvents = function(...)
  loginfo("Binding events ", FacePopEventLogic.bBoundEvent)
  if FacePopEventLogic.bBoundEvent then
    return
  end
  FacePopEventLogic.bBoundEvent = true
  Server.FacePopServer.Events.evtFetchFacePopDataDone:AddListener(FacePopEventLogic._OnFetchFacePopDataDone)
end

-- Original source @FacePopEventLogic.lua, lines 22-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopEventLogic][string:UnbindEvents]
FacePopEventLogic.UnbindEvents = function(...)
  Server.FacePopServer.Events.evtFetchFacePopDataDone:RemoveListener(FacePopEventLogic._OnFetchFacePopDataDone)
  FacePopEventLogic.bBoundEvent = false
end

-- Original source @FacePopEventLogic.lua, lines 28-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopEventLogic][string:BindPostLobbyInitEvents]
FacePopEventLogic.BindPostLobbyInitEvents = function()
  loginfo("Binding post lobby init events", FacePopEventLogic.bBoundPostLobbyInitEvent)
  if FacePopEventLogic.bBoundPostLobbyInitEvent then
    return
  end
  FacePopEventLogic.bBoundPostLobbyInitEvent = true
  Module.Guide.Config.EGuideEvent.evtPostOnGuideEnd:AddListener(FacePopEventLogic._OnPostOnGuideEnd)
end

-- Original source @FacePopEventLogic.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopEventLogic][string:UnbindPostLobbyInitEvents]
FacePopEventLogic.UnbindPostLobbyInitEvents = function()
  if Module.Guide.Config and Module.Guide.Config.EGuideEvent then
    Module.Guide.Config.EGuideEvent.evtPostOnGuideEnd:RemoveListener(FacePopEventLogic._OnPostOnGuideEnd)
  end
  FacePopEventLogic.bBoundPostLobbyInitEvent = false
end

-- Original source @FacePopEventLogic.lua, lines 44-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopEventLogic][string:_OnFetchFacePopDataDone]
FacePopEventLogic.OnFetchFacePopDataDone = function(facePopSubStage)
  loginfo("_OnFetchFacePopDataDone", facePopSubStage)
  if table.contains(Module.FacePop.Field._pendingFacepopStage, facePopSubStage) then
    table.removebyvalue(Module.FacePop.Field._pendingFacepopStage, facePopSubStage, true)
    loginfo("_OnFetchFacePopDataDone pendingFacepopStage nums: ", #Module.FacePop.Field._pendingFacepopStage)
    Module.FacePop:CheckAndShowFacePop()
  end
end

-- Original source @FacePopEventLogic.lua, lines 54-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopEventLogic][string:_OnPostOnGuideEnd]
FacePopEventLogic.OnPostOnGuideEnd = function(endGuideStageId, tryPlayNextStageId)
  local currentStackUIId = Facade.UIManager:GetCurrentStackUIId()
  if currentStackUIId == UIName2ID.BattlefieldEntryMainPanel or currentStackUIId == UIName2ID.IrisWorldEntryMainPanel then
    Module.FacePop:CheckAndShowFacePop()
  end
end

return FacePopEventLogic
