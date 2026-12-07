-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext
-- Debug sources: @WeaponUIContext.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponUIContext = {}

-- Original source @WeaponUIContext.lua, lines 15-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:Ctor]
WeaponUIContext.Ctor = function(self)
  self._frontend = UISceneObjectParamForWeapon:NewIns()
  self._backgroud = UISceneObjectParamForWeapon:NewIns()
  self._socketsData = WeaponSocketsData:NewIns()
  self._snapshot4Local = nil
  self._snapshot4Server = nil
  self._snapshot4Sync = nil
  self._uiState = EWeaponUIState.Default
  self._frontend.guid = 1
  self._backgroud.guid = 2
end

-- Original source @WeaponUIContext.lua, lines 28-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:Destroy]
WeaponUIContext.Destroy = function(self)
  releaseobject(self._frontend)
  releaseobject(self._backgroud)
  releaseobject(self._weaponPartSockets)
  self._frontend = nil
  self._backgroud = nil
  self._socketsData = nil
  self._snapshot4Local = nil
  self._snapshot4Server = nil
  self._snapshot4Sync = nil
end

-- Original source @WeaponUIContext.lua, lines 41-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:Flush]
WeaponUIContext.Flush = function(self)
  local temp = self._frontend
  self._frontend = self._backgroud
  self._backgroud = temp
  self._frontend:Copy(self._backgroud)
end

-- Original source @WeaponUIContext.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:Read]
WeaponUIContext.Read = function(self)
  return self._frontend
end

-- Original source @WeaponUIContext.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:SetWeaponData]
WeaponUIContext.SetWeaponData = function(self, data)
  local param = self:Read()
  param:SetWeaponData(data)
end

-- Original source @WeaponUIContext.lua, lines 57-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:SetSceneData]
WeaponUIContext.SetSceneData = function(self, data)
  local param = self:Read()
  param:SetSceneData(data)
end

-- Original source @WeaponUIContext.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:SetWeaponDesc]
WeaponUIContext.SetWeaponDesc = function(self, desc)
  local param = self:Read()
  param:SetWeaponDesc(desc)
end

-- Original source @WeaponUIContext.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:SetUIState]
WeaponUIContext.SetUIState = function(self, state)
  self._uiState = state
end

-- Original source @WeaponUIContext.lua, lines 72-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:SetSnapshot4Local]
WeaponUIContext.SetSnapshot4Local = function(self, desc)
  if isinvalid(desc) then
    return
  end
  if isinvalid(self._snapshot4Local) then
    self._snapshot4Local = UGPModularWeaponDesc()
  end
  self._snapshot4Local:BuildFromModularWeaponDesc(desc)
end

-- Original source @WeaponUIContext.lua, lines 83-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:SetSnapshot4Server]
WeaponUIContext.SetSnapshot4Server = function(self, desc)
  if isinvalid(desc) then
    self._snapshot4Server = nil
    return
  end
  if isinvalid(self._snapshot4Server) then
    self._snapshot4Server = UGPModularWeaponDesc()
  end
  self._snapshot4Server:BuildFromModularWeaponDesc(desc)
end

-- Original source @WeaponUIContext.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:GetWeaponData]
WeaponUIContext.GetWeaponData = function(self)
  local param = self:Read()
  return param:GetWeaponData()
end

-- Original source @WeaponUIContext.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:GetSceneData]
WeaponUIContext.GetSceneData = function(self)
  local param = self:Read()
  return param:GetSceneData()
end

-- Original source @WeaponUIContext.lua, lines 105-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:GetWeaponDesc]
WeaponUIContext.GetWeaponDesc = function(self)
  local param = self:Read()
  return param:GetWeaponDesc()
end

-- Original source @WeaponUIContext.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:GetWeaponSocketsData]
WeaponUIContext.GetWeaponSocketsData = function(self)
  return self._socketsData
end

-- Original source @WeaponUIContext.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:GetUIState]
WeaponUIContext.GetUIState = function(self)
  return self._uiState
end

-- Original source @WeaponUIContext.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:GetSnapshot4Local]
WeaponUIContext.GetSnapshot4Local = function(self)
  return self._snapshot4Local
end

-- Original source @WeaponUIContext.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:GetSnapshot4Server]
WeaponUIContext.GetSnapshot4Server = function(self)
  return self._snapshot4Server
end

-- Original source @WeaponUIContext.lua, lines 126-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponUIContext][string:GetSnapshot4Sync]
WeaponUIContext.GetSnapshot4Sync = function(self)
  if isinvalid(self._snapshot4Sync) then
    self._snapshot4Sync = UGPModularWeaponDesc()
  end
  return self._snapshot4Sync
end

return WeaponUIContext
