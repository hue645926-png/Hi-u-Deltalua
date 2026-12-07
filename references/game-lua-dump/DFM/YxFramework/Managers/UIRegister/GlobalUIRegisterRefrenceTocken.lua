-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken
-- Debug sources: @GlobalUIRegisterRefrenceTocken.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GlobalUIRegisterRefrenceTocken = {}

-- Original source @GlobalUIRegisterRefrenceTocken.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken][string:Ctor]
GlobalUIRegisterRefrenceTocken.Ctor = function(self)
  self._guid = 0
  self._owner = nil
  self._parent = nil
end

-- Original source @GlobalUIRegisterRefrenceTocken.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken][string:SetGUID]
GlobalUIRegisterRefrenceTocken.SetGUID = function(self, guid)
  self._guid = guid
end

-- Original source @GlobalUIRegisterRefrenceTocken.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken][string:SetOwner]
GlobalUIRegisterRefrenceTocken.SetOwner = function(self, owner)
  self._owner = owner
end

-- Original source @GlobalUIRegisterRefrenceTocken.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken][string:SetParent]
GlobalUIRegisterRefrenceTocken.SetParent = function(self, parent)
  self._parent = parent
end

-- Original source @GlobalUIRegisterRefrenceTocken.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken][string:GetGUID]
GlobalUIRegisterRefrenceTocken.GetGUID = function(self)
  return self._guid
end

-- Original source @GlobalUIRegisterRefrenceTocken.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken][string:GetOwner]
GlobalUIRegisterRefrenceTocken.GetOwner = function(self)
  return self._owner
end

-- Original source @GlobalUIRegisterRefrenceTocken.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken][string:GetParent]
GlobalUIRegisterRefrenceTocken.GetParent = function(self)
  return self._parent
end

-- Original source @GlobalUIRegisterRefrenceTocken.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken][string:GetIsRefrenced]
GlobalUIRegisterRefrenceTocken.GetIsRefrenced = function(self)
  return self._guid ~= 0 and isvalid(self._owner) and isvalid(self._parent)
end

-- Original source @GlobalUIRegisterRefrenceTocken.lua, lines 56-61.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken][string:MatchOwner]
GlobalUIRegisterRefrenceTocken.MatchOwner = function(self, owner)
  if self._owner == nil or owner == nil then
    return false
  end
  return self._owner == owner
end

-- Original source @GlobalUIRegisterRefrenceTocken.lua, lines 63-78.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UIRegister.GlobalUIRegisterRefrenceTocken][string:Dump]
GlobalUIRegisterRefrenceTocken.Dump = function(self, header)
  if header == nil then
    header = ""
  end
  local ownerName = isvalid(self._owner) and self._owner:ClassName() or "nil"
  local ownerPtr = isvalid(self._owner) and self._owner or "nil"
  local dump = string.format("[GlobalUIRegisterRefrenceTocken] Dump: %s, guid:%s, id:%s, instanceID:%s, owner:%s-%s", header, tostring(self._guid), tostring(SubUIHelper.DecodeTokenID2UINavID(self._guid)), tostring(SubUIHelper.DecodeTokenIDInstanceID(self._guid)), ownerName, ownerPtr)
  logwarning(dump)
end

return GlobalUIRegisterRefrenceTocken
