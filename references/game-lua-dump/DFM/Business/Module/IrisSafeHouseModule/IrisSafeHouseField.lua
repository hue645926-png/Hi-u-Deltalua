-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField
-- Debug sources: @IrisSafeHouseField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseField = {}

-- Original source @IrisSafeHouseField.lua, lines 13-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:Ctor]
IrisSafeHouseField.Ctor = function(self)
  self._operatingOperator = nil
  self._buildings = setmetatable({}, weakmeta_key)
  self._interactors = setmetatable({}, weakmeta_key)
  self._operateList = setmetatable({}, weakmeta_key)
  self.teamInviteInteractorPath = "/Game/BluePrints/Interact/SafeHouseTeamInviteInteractor.SafeHouseTeamInviteInteractor_C"
  self.irisEntryInteractorPath = "/Game/BluePrints/Interact/BP_Interactor_IrisEntrance.BP_Interactor_IrisEntrance_C"
  self.teamInviteInteractorActor = nil
  self.irisEntryInteractorActor = nil
  self.hud = nil
  self.interactorHUD = nil
  self.teamInvitePanel = nil
  self.entranceViewHandle = nil
  self._interactComps = nil
  self.teamActorTable = nil
  self.starLinkClosedTime = 0
  self.selectMode = -1
  self._prepareStateHD = -1
  self._preparedOnce = false
  self._matchTipsHD = nil
  self.enterModeHallTimespan = 0
  self._preloadSandBoxMap = 1
  self._prepareState = -1
  self.bEnteringSafeHouse = false
  self._bOpeningMainPanelByGameFlowChange = false
  self.bNeedJumpToArena = false
  self._bEnableMatchClientCheck = true
  if IsHD() then
    self._leave3DSafeHouseHandler = nil
  end
  self.nextJumpToBlackSiteUIIdx = nil
  self.bLockLeave3DSafeHouseBtnClick = false
  self._modeHallViewHandle = nil
end

-- Original source @IrisSafeHouseField.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetPreparedOnceFlag]
IrisSafeHouseField.SetPreparedOnceFlag = function(self)
  self._preparedOnce = true
end

-- Original source @IrisSafeHouseField.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:ClearPreparedOnceFlag]
IrisSafeHouseField.ClearPreparedOnceFlag = function(self)
  self._preparedOnce = false
end

-- Original source @IrisSafeHouseField.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetPreparedOnceFlag]
IrisSafeHouseField.GetPreparedOnceFlag = function(self)
  return self._preparedOnce
end

-- Original source @IrisSafeHouseField.lua, lines 84-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:AddBuilding]
IrisSafeHouseField.AddBuilding = function(self, buildingId, buildingIns)
  if self._buildings == nil then
    self._buildings = setmetatable({}, weakmeta_key)
  end
  self._buildings[buildingIns] = true
  Module.IrisSafeHouse.Config.evtSafeHouseBuildingCreate:Invoke(buildingIns)
end

-- Original source @IrisSafeHouseField.lua, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:RemoveBuilding]
IrisSafeHouseField.RemoveBuilding = function(self, buildingId, buildingIns)
  self._buildings[buildingIns] = nil
  Module.IrisSafeHouse.Config.evtSafeHouseBuildingDestroy:Invoke(buildingIns)
end

-- Original source @IrisSafeHouseField.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetBulidings]
IrisSafeHouseField.GetBulidings = function(self)
  return self._buildings
end

-- Original source @IrisSafeHouseField.lua, lines 101-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:AddInteractor]
IrisSafeHouseField.AddInteractor = function(self, interactorCmp)
  if self._interactors == nil then
    self._interactors = setmetatable({}, weakmeta_key)
  end
  self._interactors[interactorCmp] = true
  Module.IrisSafeHouse.Config.evtSafeHouseInteractorCreate:Invoke(interactorCmp)
end

-- Original source @IrisSafeHouseField.lua, lines 109-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:RemoveInteractor]
IrisSafeHouseField.RemoveInteractor = function(self, interactorCmp)
  self._interactors[interactorCmp] = nil
  Module.IrisSafeHouse.Config.evtSafeHouseInteractorDestroy:Invoke(interactorCmp)
end

-- Original source @IrisSafeHouseField.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetInteractors]
IrisSafeHouseField.GetInteractors = function(self)
  return self._interactors
end

-- Original source @IrisSafeHouseField.lua, lines 119-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:AddOperator]
IrisSafeHouseField.AddOperator = function(self, operator, type, distance, distanceToScreenCenter, customTitle)
  if self._operateList == nil then
    self._operateList = setmetatable({}, weakmeta_key)
  end
  if self._operateList[operator] then
    self._operateList[operator].type = type
    self._operateList[operator].distance = distance
    self._operateList[operator].distanceToScreenCenter = distanceToScreenCenter
    self._operateList[operator].customTitle = customTitle
  else
    self._operateList[operator] = {
      type = type,
      distance = distance,
      distanceToScreenCenter = distanceToScreenCenter,
      customTitle = customTitle
    }
  end
  Module.IrisSafeHouse.Config.evtUpdateInteractor:Invoke()
end

-- Original source @IrisSafeHouseField.lua, lines 134-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:RemoveOperator]
IrisSafeHouseField.RemoveOperator = function(self, operator)
  self._operateList[operator] = nil
  Module.IrisSafeHouse.Config.evtUpdateInteractor:Invoke()
end

-- Original source @IrisSafeHouseField.lua, lines 139-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:ClearAllOperators]
IrisSafeHouseField.ClearAllOperators = function(self)
  self._operateList = setmetatable({}, weakmeta_key)
  Module.IrisSafeHouse.Config.evtUpdateInteractor:Invoke()
end

-- Original source @IrisSafeHouseField.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetOperatingOperator]
IrisSafeHouseField.SetOperatingOperator = function(self, operator)
  self._operatingOperator = operator
end

-- Original source @IrisSafeHouseField.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetOperatingOperator]
IrisSafeHouseField.GetOperatingOperator = function(self)
  return self._operatingOperator
end

-- Original source @IrisSafeHouseField.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetOperators]
IrisSafeHouseField.GetOperators = function(self)
  return self._operateList
end

-- Original source @IrisSafeHouseField.lua, lines 156-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:AddInteractorComponent]
IrisSafeHouseField.AddInteractorComponent = function(self, inComp)
  if self._interactComps == nil then
    self._interactComps = {}
  end
  if self._interactComps[inComp] == nil then
    self._interactComps[inComp] = true
  end
end

-- Original source @IrisSafeHouseField.lua, lines 166-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:ReleaseInteractorComponent]
IrisSafeHouseField.ReleaseInteractorComponent = function(self, inComp)
  if self._interactComps[inComp] ~= nil then
    self._interactComps[inComp] = nil
  end
end

-- Original source @IrisSafeHouseField.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetPrepareStateHD]
IrisSafeHouseField.SetPrepareStateHD = function(self, newState)
  self._prepareStateHD = newState
end

-- Original source @IrisSafeHouseField.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetPrepareStateHD]
IrisSafeHouseField.GetPrepareStateHD = function(self)
  return self._prepareStateHD
end

-- Original source @IrisSafeHouseField.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetSafeHouseHUD]
IrisSafeHouseField.SetSafeHouseHUD = function(self, uiIns)
  self._safeHouseHUD = uiIns
end

-- Original source @IrisSafeHouseField.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetSafeHouseInteractor]
IrisSafeHouseField.SetSafeHouseInteractor = function(self, uiIns)
end

-- Original source @IrisSafeHouseField.lua, lines 192-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetMatchTipsHD]
IrisSafeHouseField.SetMatchTipsHD = function(self, uiIns)
  if uiIns then
    self._matchTipsHD = makeweak(uiIns)
  else
    self._matchTipsHD = nil
  end
end

-- Original source @IrisSafeHouseField.lua, lines 200-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetMatchTipsHD]
IrisSafeHouseField.GetMatchTipsHD = function(self)
  if self._matchTipsHD then
    return getfromweak(self._matchTipsHD)
  end
  return nil
end

-- Original source @IrisSafeHouseField.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetEquipTotalValue]
IrisSafeHouseField.SetEquipTotalValue = function(self, totalValue)
  self._totalValue = totalValue
end

-- Original source @IrisSafeHouseField.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetEquipTotalValue]
IrisSafeHouseField.GetEquipTotalValue = function(self)
  return self._totalValue
end

-- Original source @IrisSafeHouseField.lua, lines 217-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetSyncMapControllerIns]
IrisSafeHouseField.GetSyncMapControllerIns = function(self)
  if not isvalid(self.syncMapController) then
    self.syncMapController = ASyncMap.Get(GetWorld())
  end
end

-- Original source @IrisSafeHouseField.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetSyncMapController]
IrisSafeHouseField.GetSyncMapController = function(self)
  return self.syncMapController
end

-- Original source @IrisSafeHouseField.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetPreloadSandBoxMap]
IrisSafeHouseField.SetPreloadSandBoxMap = function(self, preloadNum)
  self._preloadSandBoxMap = preloadNum
end

-- Original source @IrisSafeHouseField.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetPreloadSandBoxMap]
IrisSafeHouseField.GetPreloadSandBoxMap = function(self)
  return self._preloadSandBoxMap
end

-- Original source @IrisSafeHouseField.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetPrepareState]
IrisSafeHouseField.SetPrepareState = function(self, newState)
  self._prepareState = newState
end

-- Original source @IrisSafeHouseField.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetPrepareState]
IrisSafeHouseField.GetPrepareState = function(self)
  return self._prepareState
end

-- Original source @IrisSafeHouseField.lua, lines 243-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetSOLRankScoreLimitConfig]
IrisSafeHouseField.GetSOLRankScoreLimitConfig = function(self)
  if not isvalid(self.RankScoreLimitConfig) then
    self.RankScoreLimitConfig = Facade.TableManager:GetTable("RankScoreLimitConfig")
  end
  return self.RankScoreLimitConfig
end

-- Original source @IrisSafeHouseField.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetNeedJumpToArena]
IrisSafeHouseField.SetNeedJumpToArena = function(self, bNeedJumpToArena)
  self.bNeedJumpToArena = bNeedJumpToArena
end

-- Original source @IrisSafeHouseField.lua, lines 254-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetNeedJumpToArena]
IrisSafeHouseField.GetNeedJumpToArena = function(self)
  return self.bNeedJumpToArena
end

-- Original source @IrisSafeHouseField.lua, lines 259-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetLeave3DSafeHouseHandler]
IrisSafeHouseField.SetLeave3DSafeHouseHandler = function(self, newHandler)
  if IsHD() then
    self._leave3DSafeHouseHandler = newHandler
  end
end

-- Original source @IrisSafeHouseField.lua, lines 265-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetLeave3DSafeHouseHandler]
IrisSafeHouseField.GetLeave3DSafeHouseHandler = function(self)
  if IsHD() then
    return self._leave3DSafeHouseHandler
  end
end

-- Original source @IrisSafeHouseField.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:EnableMatchClientCheck]
IrisSafeHouseField.EnableMatchClientCheck = function(self, bEnable)
  self._bEnableMatchClientCheck = bEnable
end

-- Original source @IrisSafeHouseField.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetEnableMatchClientCheck]
IrisSafeHouseField.GetEnableMatchClientCheck = function(self)
  return self._bEnableMatchClientCheck
end

-- Original source @IrisSafeHouseField.lua, lines 280-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:LockOrUnLockLeave3DSafeHouseBtnClick]
IrisSafeHouseField.LockOrUnLockLeave3DSafeHouseBtnClick = function(self, bLock)
  bLock = setdefault(bLock, false)
  self.bLockLeave3DSafeHouseBtnClick = false
  if self.LockLeave3DSafeHouseBtnClickTimer then
    Timer.CancelDelay(self.LockLeave3DSafeHouseBtnClickTimer)
    self.LockLeave3DSafeHouseBtnClickTimer = nil
  end
  if bLock then
    self.bLockLeave3DSafeHouseBtnClick = true
    self.LockLeave3DSafeHouseBtnClickTimer = Timer.DelayCall(0.1, function(caller)
      caller:LockOrUnLockLeave3DSafeHouseBtnClick(false)
    end, self)
  end
end

-- Original source @IrisSafeHouseField.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:SetModeLobbyViewHandle]
IrisSafeHouseField.SetModeLobbyViewHandle = function(self, viewHandle)
  self._modeHallViewHandle = viewHandle
end

-- Original source @IrisSafeHouseField.lua, lines 299-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseField][string:GetModeLobbyViewHandle]
IrisSafeHouseField.GetModeLobbyViewHandle = function(self)
  return self._modeHallViewHandle
end

return IrisSafeHouseField
