-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView
-- Debug sources: @CommonRegisterUIView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonRegisterUIView = {}

-- Original source @CommonRegisterUIView.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView][string:Ctor]
CommonRegisterUIView.Ctor = function(self)
  self._componentsRefrence = {}
end

-- Original source @CommonRegisterUIView.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView][string:Destroy]
CommonRegisterUIView.Destroy = function(self)
  self:ClearGlobalRegisterComponents()
end

-- Original source @CommonRegisterUIView.lua, lines 16-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView][string:AddGlobalRegisterSubUI]
CommonRegisterUIView.AddGlobalRegisterSubUI = function(self, componentID, uiNavID, bUseGlobalRegister, inParent, ...)
  local parent = inParent
  if parent == nil then
    parent = self:GetDefaultParentOnAddGlobalRegisterSubUI()
  end
  if isinvalid(parent) then
    logerror("[CommonRegisterUIView]: AddGlobalRegisterSubUI, GetDefaultParentOnAddGlobalRegisterSubUI is nil!", componentID)
    return nil
  end
  local guid, bRefrenced = self:GetRefrencedGUID(componentID)
  if bRefrenced then
    return self:GetGlobalRegisterSubUI(componentID)
  end
  if not bUseGlobalRegister then
    local component = self:_InternalAddSubUIFallback(componentID, uiNavID, parent)
    return component
  end
  local componentWeakUIIns, componentGUID = Facade.UIRegisterManager:AddGlobalRegisterUI(uiNavID, self, parent, ...)
  if componentWeakUIIns == nil then
    logerror("[CommonRegisterUIView]: AddGlobalRegisterSubUI, componentWeakUIIns is invalid!", componentID, uiNavID)
    local component = self:_InternalAddSubUIFallback(componentID, uiNavID, parent)
    return component
  end
  self._componentsRefrence[componentID] = componentGUID
  return getfromweak(componentWeakUIIns)
end

-- Original source @CommonRegisterUIView.lua, lines 47-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView][string:RemoveGlobalRegisterSubUI]
CommonRegisterUIView.RemoveGlobalRegisterSubUI = function(self, componentID, bUnRefrence)
  bUnRefrence = setdefault(bUnRefrence, true)
  local guid, bRefrenced = self:GetRefrencedGUID(componentID)
  if not bRefrenced then
    return
  end
  Facade.UIRegisterManager:RemoveGlobalRegisterUI(guid, self)
  if not bUnRefrence then
    return
  end
  self._componentsRefrence[componentID] = nil
end

-- Original source @CommonRegisterUIView.lua, lines 60-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView][string:SetGlobalRegisterSubUIActive]
CommonRegisterUIView.SetGlobalRegisterSubUIActive = function(self, componentID, bActive)
  local ui = self:GetGlobalRegisterSubUI(componentID)
  if isinvalid(ui) then
    return
  end
  bActive = setdefault(bActive, false)
  ui:SetActive(bActive)
end

-- Original source @CommonRegisterUIView.lua, lines 70-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView][string:GetGlobalRegisterSubUI]
CommonRegisterUIView.GetGlobalRegisterSubUI = function(self, componentID)
  local guid, bRefrenced = self:GetRefrencedGUID(componentID)
  if not bRefrenced then
    return nil
  end
  local componentWeakUIIns = Facade.UIRegisterManager:GetGlobalRegisterUI(guid)
  if componentWeakUIIns == nil then
    return nil
  end
  return getfromweak(componentWeakUIIns)
end

-- Original source @CommonRegisterUIView.lua, lines 82-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView][string:ClearGlobalRegisterComponents]
CommonRegisterUIView.ClearGlobalRegisterComponents = function(self)
  for key, value in pairs(self._componentsRefrence) do
    self:RemoveGlobalRegisterSubUI(key, false)
  end
  self._componentsRefrence = {}
end

-- Original source @CommonRegisterUIView.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView][string:GetDefaultParentOnAddGlobalRegisterSubUI]
CommonRegisterUIView.GetDefaultParentOnAddGlobalRegisterSubUI = function(self)
  return nil
end

-- Original source @CommonRegisterUIView.lua, lines 93-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView][string:GetRefrencedGUID]
CommonRegisterUIView.GetRefrencedGUID = function(self, componentID)
  local guid = self._componentsRefrence[componentID]
  if guid == nil or guid == 0 then
    return guid, false
  end
  return guid, true
end

-- Original source @CommonRegisterUIView.lua, lines 101-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonRegisterUIView][string:_InternalAddSubUIFallback]
CommonRegisterUIView.InternalAddSubUIFallback = function(self, componentID, uiNavID, parent)
  local componentWeakUIIns, instanceID = Facade.UIManager:AddSubUI(self, uiNavID, parent)
  local component = getfromweak(componentWeakUIIns)
  return component
end

return CommonRegisterUIView
