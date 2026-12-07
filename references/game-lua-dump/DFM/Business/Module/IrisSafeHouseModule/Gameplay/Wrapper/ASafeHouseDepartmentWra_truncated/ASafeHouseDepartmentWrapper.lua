-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseDepartmentWra<truncated>
-- Debug sources: @ASafeHouseDepartmentWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ASafeHouseDepartmentWra_truncated = {}

-- Original source @ASafeHouseDepartmentWrapper.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseDepartmentWra<truncated>][string:Ctor]
ASafeHouseDepartmentWra_truncated.Ctor = function(self, cppIns)
  rawset(self, "_bIgnoreWorldForceGc", true)
end

-- Original source @ASafeHouseDepartmentWrapper.lua, lines 33-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseDepartmentWra<truncated>][string:Imp_ReceiveBeginPlay]
ASafeHouseDepartmentWra_truncated.Imp_ReceiveBeginPlay = function(self)
  self._bIsPlaying = true
  self:UpdateInfo()
  self:AddLuaEvent(Facade.UIManager.Events.evtOnCultureChanged, self.UpdateInfo, self)
  local widgetComponent = UE.GameplayBlueprintHelper.FindComponentByClass(self, UE.WidgetComponent)
  if isvalid(widgetComponent) then
    widgetComponent:SetTickWhenOffscreen(false)
  end
end

-- Original source @ASafeHouseDepartmentWrapper.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseDepartmentWra<truncated>][string:Imp_ReceiveEndPlay]
ASafeHouseDepartmentWra_truncated.Imp_ReceiveEndPlay = function(self)
  self._bIsPlaying = false
  self:RemoveAllLuaEvent()
end

-- Original source @ASafeHouseDepartmentWrapper.lua, lines 54-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseDepartmentWra<truncated>][string:UpdateInfo]
ASafeHouseDepartmentWra_truncated.UpdateInfo = function(self)
  if self:IsValidActor() == false then
    return
  end
  local objectSoftPath = FSoftObjectPath()
  objectSoftPath:SetPath(DepartmentIconMapping[self.DepartmentType])
  self:SetInfo(objectSoftPath, DepartmentTitleMapping[self.DepartmentType])
end

-- Original source @ASafeHouseDepartmentWrapper.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseDepartmentWra<truncated>][string:IsValidActor]
ASafeHouseDepartmentWra_truncated.IsValidActor = function(self)
  logerror("[v_dzhanshen] ASafeHouseDepartmentWrapper IsValidActor cppinst=", self.__cppinst)
  return isvalid(self) and isvalid(self.__cppinst) and self._bIsPlaying == true
end

return ASafeHouseDepartmentWra_truncated
