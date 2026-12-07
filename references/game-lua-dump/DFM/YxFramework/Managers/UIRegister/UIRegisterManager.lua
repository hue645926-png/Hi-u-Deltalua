-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UIRegister.UIRegisterManager
-- Debug sources: @UIRegisterManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIRegisterManager = {}

-- Original source @UIRegisterManager.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.UIRegisterManager][string:Ctor]
UIRegisterManager.Ctor = function(self)
  self._register = GlobalUIRegister:NewIns()
end

-- Original source @UIRegisterManager.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.UIRegisterManager][string:Destroy]
UIRegisterManager.Destroy = function(self)
  releaseobject(self._register)
  self._register = nil
end

-- Original source @UIRegisterManager.lua, lines 24-31.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.UIRegisterManager][string:AddGlobalRegisterUI]
UIRegisterManager.AddGlobalRegisterUI = function(self, uiNavID, owner, parent, ...)
  local register = self:GetGlobalUIRegister()
  if register == nil then
    return nil, 0
  end
  local instanceWrapper, guid = register:Add(uiNavID, owner, parent, ...)
  return instanceWrapper, guid
end

-- Original source @UIRegisterManager.lua, lines 33-40.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.UIRegisterManager][string:RemoveGlobalRegisterUI]
UIRegisterManager.RemoveGlobalRegisterUI = function(self, guid, inOwner)
  local register = self:GetGlobalUIRegister()
  if register == nil then
    return 0
  end
  local guid = register:Remove(guid, inOwner)
  return guid
end

-- Original source @UIRegisterManager.lua, lines 42-49.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.UIRegisterManager][string:GetGlobalRegisterUI]
UIRegisterManager.GetGlobalRegisterUI = function(self, guid)
  local register = self:GetGlobalUIRegister()
  if register == nil then
    return nil, 0
  end
  local instanceWrapper = register:GetSubUI(guid)
  return instanceWrapper
end

-- Original source @UIRegisterManager.lua, lines 51-57.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.UIRegisterManager][string:PreLoadGlobalRegisterUI]
UIRegisterManager.PreLoadGlobalRegisterUI = function(self)
  local register = self:GetGlobalUIRegister()
  if register == nil then
    return
  end
  register:PreLoad()
end

-- Original source @UIRegisterManager.lua, lines 59-65.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.UIRegisterManager][string:UnLoadGlobalRegisterUI]
UIRegisterManager.UnLoadGlobalRegisterUI = function(self, bReleaseResources)
  local register = self:GetGlobalUIRegister()
  if register == nil then
    return
  end
  register:UnLoad(bReleaseResources)
end

-- Original source @UIRegisterManager.lua, lines 67-73.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.UIRegisterManager][string:Dump]
UIRegisterManager.Dump = function(self)
  local register = self:GetGlobalUIRegister()
  if register == nil then
    return
  end
  register:Dump()
end

-- Original source @UIRegisterManager.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.UIRegisterManager][string:GetGlobalUIRegister]
UIRegisterManager.GetGlobalUIRegister = function(self)
  return self._register
end

return UIRegisterManager
