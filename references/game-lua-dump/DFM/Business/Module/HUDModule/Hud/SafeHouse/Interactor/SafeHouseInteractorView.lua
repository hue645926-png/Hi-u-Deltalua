-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView
-- Debug sources: @SafeHouseInteractorView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeHouseInteractorView = {}

-- Original source @SafeHouseInteractorView.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:Ctor]
SafeHouseInteractorView.Ctor = function(self)
  self:InjectLua()
  self._interactorIcons = setmetatable({}, weakmeta_key)
  Module.IrisSafeHouse.Field:SetSafeHouseInteractor3D(self)
end

-- Original source @SafeHouseInteractorView.lua, lines 20-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:GetInjectionList]
SafeHouseInteractorView.GetInjectionList = function(self)
  local list = LuaUIHUDBaseView.GetInjectionList(self)
  table.append(list, {
    "AddNPCICON",
    "RemoveNPCICON"
  })
  return list
end

-- Original source @SafeHouseInteractorView.lua, lines 29-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:OnOpen]
SafeHouseInteractorView.OnOpen = function(self)
  self:_BuildingInit()
  self:_NPCInit()
  self:_AddListeners()
end

-- Original source @SafeHouseInteractorView.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:OnClose]
SafeHouseInteractorView.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SafeHouseInteractorView.lua, lines 41-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:_AddListeners]
SafeHouseInteractorView.AddListeners = function(self)
  self:AddLuaEvent(Module.IrisSafeHouse.Config.evtSafeHouseBuildingCreate, self._OnBuildingCreate, self)
  self:AddLuaEvent(Module.IrisSafeHouse.Config.evtSafeHouseBuildingDestroy, self._OnBuildingDestroy, self)
  self:AddLuaEvent(Module.IrisSafeHouse.Config.evtSafeHouseInteractorCreate, self._OnNPCInteractCmpCreate, self)
  self:AddLuaEvent(Module.IrisSafeHouse.Config.evtSafeHouseInteractorDestroy, self._OnNPCInteractCmpDestroy, self)
end

-- Original source @SafeHouseInteractorView.lua, lines 49-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:_BuildingInit]
SafeHouseInteractorView.BuildingInit = function(self)
  logerror("[v_dzhanshen] SafeHouseInteractorView:_BuildingInit bInSafeHouse3D=" .. tostring(Server.IrisSafeHouseServer.bInSafeHouse3D))
  if Server.IrisSafeHouseServer.bInSafeHouse3D then
    local buildings = Module.IrisSafeHouse.Field:GetBulidings()
    if isvalid(buildings) then
      for buildingIns, value in pairs(buildings) do
        if isvalid(buildingIns) and buildingIns:IsValidActor() == true and value then
          self:_OnBuildingCreate(buildingIns)
        end
      end
    end
  end
end

-- Original source @SafeHouseInteractorView.lua, lines 64-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:_OnBuildingCreate]
SafeHouseInteractorView.OnBuildingCreate = function(self, buildingIns)
  if isvalid(buildingIns) and buildingIns:IsValidActor() == true then
    self:AddBuilding(buildingIns)
  end
end

-- Original source @SafeHouseInteractorView.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:_OnBuildingDestroy]
SafeHouseInteractorView.OnBuildingDestroy = function(self, buildingIns)
  self:RemoveBuilding(buildingIns)
end

-- Original source @SafeHouseInteractorView.lua, lines 75-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:_NPCInit]
SafeHouseInteractorView.NPCInit = function(self)
  if Server.IrisSafeHouseServer.bInSafeHouse3D then
    local NPCs = Module.IrisSafeHouse.Field:GetInteractors()
    if isvalid(NPCs) then
      for interactorCmp, value in pairs(NPCs) do
        if isvalid(interactorCmp) and interactorCmp:IsValidActor() == true and value then
          self:_OnNPCInteractCmpCreate(interactorCmp)
        end
      end
    end
  end
end

-- Original source @SafeHouseInteractorView.lua, lines 88-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:_OnNPCInteractCmpCreate]
SafeHouseInteractorView.OnNPCInteractCmpCreate = function(self, interactorCmp)
  if isvalid(interactorCmp) and interactorCmp:IsValidActor() == true and isvalid(interactorCmp.NPCType) then
    self:AddInteractorCmp(interactorCmp)
  end
end

-- Original source @SafeHouseInteractorView.lua, lines 95-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Hud.SafeHouse.Interactor.SafeHouseInteractorView][string:_OnNPCInteractCmpDestroy]
SafeHouseInteractorView.OnNPCInteractCmpDestroy = function(self, interactorCmp)
  if isvalid(interactorCmp) then
    self:RemoveInteractorCmp(interactorCmp)
    self._interactorIcons[interactorCmp] = nil
  end
end

return SafeHouseInteractorView
