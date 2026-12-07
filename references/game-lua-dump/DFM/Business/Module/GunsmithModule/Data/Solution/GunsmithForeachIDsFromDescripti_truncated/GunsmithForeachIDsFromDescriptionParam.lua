-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>
-- Debug sources: @GunsmithForeachIDsFromDescriptionParam.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithForeachIDsFromDescripti_truncated = {}

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:Destroy]
GunsmithForeachIDsFromDescripti_truncated.Destroy = function(self)
  self:Reset()
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 30-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:Reset]
GunsmithForeachIDsFromDescripti_truncated.Reset = function(self)
  self._weaponDescription = nil
  self._weaponDescription4Server = nil
  self._fOnSuccessCallback = nil
  self._fOnFailedCallback = nil
  self._groupID = nil
  self._skinID = nil
  self._cache = nil
  self._bContainedPendant = nil
  self._bContainsFromInventory = nil
  self._socketGUID2IDs = nil
  self._weaponItemID = nil
  self._lastSocketGUID2IDs = nil
  self._usedSocketGUID2IDsServer = nil
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 48-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:OnInit]
GunsmithForeachIDsFromDescripti_truncated.OnInit = function(self)
  self._lastSocketGUID2IDs = {}
  self._usedSocketGUID2IDsServer = {}
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 53-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:IsValid]
GunsmithForeachIDsFromDescripti_truncated.IsValid = function(weaponDescription)
  local bIsNotValid = isinvalid(weaponDescription)
  if bIsNotValid then
    return false
  end
  local socketGUID2IDs = WeaponAssemblyTool.Desc_To_SocketGUID2IDs(weaponDescription)
  local bIsEmpty = table.isempty(socketGUID2IDs)
  if bIsEmpty then
    return false
  end
  return true
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 68-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:CreateParam]
GunsmithForeachIDsFromDescripti_truncated.CreateParam = function()
  local param = GunsmithForeachIDsFromDescriptionParam:NewIns()
  return param
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 73-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:OnInitParam]
GunsmithForeachIDsFromDescripti_truncated.OnInitParam = function(self, weaponDescription, weaponDescription4Server, fOnSuccessCallback, fOnFailedCallback, groupID, skinID, cache, bContainedPendant, bContainsFromInventory)
  skinID = skinID or GPModularWeaponDescLogic.GetSkinID(weaponDescription)
  local weaponItemID = WeaponAssemblyTool.GetWeaponIDFromWeaponDescription(weaponDescription)
  local socketGUID2IDs = WeaponAssemblyTool.Desc_To_SocketGUID2IDs(weaponDescription)
  self._weaponDescription = weaponDescription
  self._weaponDescription4Server = weaponDescription4Server
  self._fOnSuccessCallback = fOnSuccessCallback
  self._fOnFailedCallback = fOnFailedCallback
  self._groupID = groupID
  self._skinID = skinID
  self._cache = cache or {}
  self._bContainedPendant = setdefault(bContainedPendant, false)
  self._bContainsFromInventory = setdefault(bContainsFromInventory, true)
  self._socketGUID2IDs = socketGUID2IDs
  self._weaponItemID = weaponItemID
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetWeaponDescription]
GunsmithForeachIDsFromDescripti_truncated.GetWeaponDescription = function(self)
  return self._weaponDescription
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetWeaponDescription4Server]
GunsmithForeachIDsFromDescripti_truncated.GetWeaponDescription4Server = function(self)
  return self._weaponDescription4Server
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetGroupID]
GunsmithForeachIDsFromDescripti_truncated.GetGroupID = function(self)
  return self._groupID
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetSkinID]
GunsmithForeachIDsFromDescripti_truncated.GetSkinID = function(self)
  return self._skinID
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetCache]
GunsmithForeachIDsFromDescripti_truncated.GetCache = function(self)
  return self._cache
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:AddItemID4Cache]
GunsmithForeachIDsFromDescripti_truncated.AddItemID4Cache = function(self, itemID, index)
  self._cache[itemID] = index
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetBContainedPendant]
GunsmithForeachIDsFromDescripti_truncated.GetBContainedPendant = function(self)
  return self._bContainedPendant
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetBContainsFromInventory]
GunsmithForeachIDsFromDescripti_truncated.GetBContainsFromInventory = function(self)
  return self._bContainsFromInventory
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetSocketGUID2IDs]
GunsmithForeachIDsFromDescripti_truncated.GetSocketGUID2IDs = function(self)
  return self._socketGUID2IDs
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:SetSocketGUID2IDs]
GunsmithForeachIDsFromDescripti_truncated.SetSocketGUID2IDs = function(self, socketGUID2IDs)
  self._socketGUID2IDs = socketGUID2IDs
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetWeaponItemID]
GunsmithForeachIDsFromDescripti_truncated.GetWeaponItemID = function(self)
  return self._weaponItemID
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetLastSocketGUID2IDs]
GunsmithForeachIDsFromDescripti_truncated.GetLastSocketGUID2IDs = function(self)
  return self._lastSocketGUID2IDs
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:SetLastSocketGUID2IDs]
GunsmithForeachIDsFromDescripti_truncated.SetLastSocketGUID2IDs = function(self, lastSocketGUID2IDs)
  self._lastSocketGUID2IDs = lastSocketGUID2IDs
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:AddItemID4LastSocketGUID2IDs]
GunsmithForeachIDsFromDescripti_truncated.AddItemID4LastSocketGUID2IDs = function(self, socketGUID, itemID)
  self._lastSocketGUID2IDs[socketGUID] = itemID
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:GetUsedSocketGUID2IDsServer]
GunsmithForeachIDsFromDescripti_truncated.GetUsedSocketGUID2IDsServer = function(self)
  return self._usedSocketGUID2IDsServer
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:SetUsedSocketGUID2IDsServer]
GunsmithForeachIDsFromDescripti_truncated.SetUsedSocketGUID2IDsServer = function(self, usedSocketGUID2IDsServer)
  self._usedSocketGUID2IDsServer = usedSocketGUID2IDsServer
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:AddItemID4UsedSocketGUID2IDsServer]
GunsmithForeachIDsFromDescripti_truncated.AddItemID4UsedSocketGUID2IDsServer = function(self, socketGUID, itemID)
  self._usedSocketGUID2IDsServer[socketGUID] = itemID
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 161-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:InvokeSuccessCallback]
GunsmithForeachIDsFromDescripti_truncated.InvokeSuccessCallback = function(self, inSocketGUID, inItemID, inItemGUID, bFromInventory)
  local bIsValid = isvalid(self._fOnSuccessCallback) and inItemGUID and inItemGUID ~= 0
  if not bIsValid then
    return
  end
  self._fOnSuccessCallback(inSocketGUID, inItemID, inItemGUID, bFromInventory)
end

-- Original source @GunsmithForeachIDsFromDescriptionParam.lua, lines 169-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Solution.GunsmithForeachIDsFromDescripti<truncated>][string:InvokeFailedCallback]
GunsmithForeachIDsFromDescripti_truncated.InvokeFailedCallback = function(self, inSocketGUID, inItemID, inItemGUID)
  local bIsValid = isvalid(self._fOnFailedCallback)
  if not bIsValid then
    return
  end
  self._fOnFailedCallback(inSocketGUID, inItemID, inItemGUID)
end

return GunsmithForeachIDsFromDescripti_truncated
