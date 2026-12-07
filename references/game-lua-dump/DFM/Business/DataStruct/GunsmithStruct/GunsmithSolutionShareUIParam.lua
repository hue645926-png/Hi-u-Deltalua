-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithSolutionShareUIParam
-- Debug source: @GunsmithSolutionShareUIParam.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithSolutionShareUIParam.lua
-- Native chunk: module_bytecode/000059_GunsmithSolutionShareUIParam.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local EGunsmtihSolutionShareSourceType = require("DFM.Business.Module.GunsmithModule.Define.EGunsmtihSolutionShareSourceType")
local GunsmithSolutionShareUIParam = class("GunsmithSolutionShareUIParam", LuaObject)

function GunsmithSolutionShareUIParam:Ctor()
  self._propinfoFromShare = nil
  self._groupID = ESlotGroup.None
  self._sourceType = EGunsmtihSolutionShareSourceType.Unknown
end

function GunsmithSolutionShareUIParam:Destroy()
  self:Reset()
end

function GunsmithSolutionShareUIParam:Reset()
  self._propinfoFromShare = nil
  self._groupID = nil
  self._sourceType = nil
end

function GunsmithSolutionShareUIParam.Default()
  local uiParam = GunsmithSolutionShareUIParam:NewIns()
  return uiParam
end

function GunsmithSolutionShareUIParam.CreateParam4AssemblySOL(propinfo)
  local uiParam = GunsmithSolutionShareUIParam:NewIns()
  uiParam:SetPropInfoFromShare(propinfo)
  uiParam:SetGroupID(ESlotGroup.Player)
  uiParam:SetSourceType(EGunsmtihSolutionShareSourceType.AssemblySOL)
  return uiParam
end

function GunsmithSolutionShareUIParam.CreateParam4AssemblyMP(propinfo)
  local uiParam = GunsmithSolutionShareUIParam:NewIns()
  uiParam:SetPropInfoFromShare(propinfo)
  uiParam:SetGroupID(ESlotGroup.MPApply)
  uiParam:SetSourceType(EGunsmtihSolutionShareSourceType.AssemblyMP)
  return uiParam
end

function GunsmithSolutionShareUIParam:SetPropInfoFromShare(propinfo)
  self._propinfoFromShare = propinfo
end

function GunsmithSolutionShareUIParam:GetPropInfoFromShare()
  return self._propinfoFromShare
end

function GunsmithSolutionShareUIParam:SetGroupID(groupID)
  self._groupID = groupID
end

function GunsmithSolutionShareUIParam:GetGroupID()
  return self._groupID
end

function GunsmithSolutionShareUIParam:SetSourceType(sourceType)
  self._sourceType = sourceType
end

function GunsmithSolutionShareUIParam:GetSourceType()
  return self._sourceType
end

return GunsmithSolutionShareUIParam
