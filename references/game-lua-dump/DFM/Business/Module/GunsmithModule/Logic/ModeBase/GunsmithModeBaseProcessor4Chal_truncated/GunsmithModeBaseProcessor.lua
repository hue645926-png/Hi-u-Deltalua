-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>
-- Debug sources: @GunsmithModeBaseProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithModeBaseProcessor4Chal_truncated = {}

-- Original source @GunsmithModeBaseProcessor.lua, lines 75-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:Reset]
GunsmithModeBaseProcessor4Chal_truncated.Reset = function(self)
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 81-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetMeta]
GunsmithModeBaseProcessor4Chal_truncated.GetMeta = function(self)
  return self.ModeMeta
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 82-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetInventorySlotGroup]
GunsmithModeBaseProcessor4Chal_truncated.GetInventorySlotGroup = function(self)
  return self.ModeMeta.InventorySlotGroup
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 83-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetRangeSlotGroup]
GunsmithModeBaseProcessor4Chal_truncated.GetRangeSlotGroup = function(self)
  return self.ModeMeta.RangeSlotGroup
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 86-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetSolutionStorageSlotGroup]
GunsmithModeBaseProcessor4Chal_truncated.GetSolutionStorageSlotGroup = function(self)
  return self.ModeMeta.SolutionStorageSlotGroup
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 89-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetDepositWAssemblyType]
GunsmithModeBaseProcessor4Chal_truncated.GetDepositWAssemblyType = function(self)
  return self.ModeMeta.DepositWAssemblyType
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 91-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetSolutionWAssemblyType]
GunsmithModeBaseProcessor4Chal_truncated.GetSolutionWAssemblyType = function(self)
  return self.ModeMeta.SolutionWAssemblyType
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 94-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetDepositArmedForceMode]
GunsmithModeBaseProcessor4Chal_truncated.GetDepositArmedForceMode = function(self)
  return self.ModeMeta.DepositArmedForceMode
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 96-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetSolutionArmedForceMode]
GunsmithModeBaseProcessor4Chal_truncated.GetSolutionArmedForceMode = function(self)
  return self.ModeMeta.SolutionArmedForceMode
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 98-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetCurrencyClientType]
GunsmithModeBaseProcessor4Chal_truncated.GetCurrencyClientType = function(self)
  return self.ModeMeta.CurrencyClientType
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 99-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetCurrencyItemId]
GunsmithModeBaseProcessor4Chal_truncated.GetCurrencyItemId = function(self)
  return self.ModeMeta.CurrencyItemId
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 104-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:_GetContextGroupID]
GunsmithModeBaseProcessor4Chal_truncated.GetContextGroupID = function(self)
  local fGetGroupID = GunsmithUIContextLogic.GetGroupID
  if fGetGroupID == nil then
    return nil
  end
  local groupID = fGetGroupID()
  if groupID == nil or groupID == ESlotGroup.None then
    return nil
  end
  return groupID
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 120-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:_ResolveGroupID]
GunsmithModeBaseProcessor4Chal_truncated.ResolveGroupID = function(self, inGroupID)
  if inGroupID and inGroupID ~= ESlotGroup.None then
    return inGroupID
  end
  local contextGroupID = self:_GetContextGroupID()
  if contextGroupID then
    return contextGroupID
  end
  return self:GetInventorySlotGroup()
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 153-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetItem]
GunsmithModeBaseProcessor4Chal_truncated.GetItem = function(self, itemID, itemGUID, inGroupID, ...)
  inGroupID = self:_ResolveGroupID(inGroupID)
  if itemGUID and itemGUID ~= 0 then
    return Server.InventoryServer:GetItemByGid(itemGUID, inGroupID)
  end
  if itemID and itemID ~= 0 then
    return Server.InventoryServer:GetItemFromID(itemID, inGroupID, 1)
  end
  return nil
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 165-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetItemFromID]
GunsmithModeBaseProcessor4Chal_truncated.GetItemFromID = function(self, itemID, inGroupID, index, ...)
  inGroupID = self:_ResolveGroupID(inGroupID)
  if itemID == nil or itemID == 0 then
    return nil
  end
  index = setdefault(index, 1)
  return Server.InventoryServer:GetItemFromID(itemID, inGroupID, index)
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 175-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetItemList]
GunsmithModeBaseProcessor4Chal_truncated.GetItemList = function(self, itemID, inGroupID, ...)
  inGroupID = self:_ResolveGroupID(inGroupID)
  if itemID == nil or itemID == 0 then
    return nil
  end
  return Server.InventoryServer:GetItemsById(itemID, inGroupID)
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 184-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetPropInfo]
GunsmithModeBaseProcessor4Chal_truncated.GetPropInfo = function(self, itemID, itemGUID, inGroupID, ...)
  inGroupID = self:_ResolveGroupID(inGroupID)
  if itemGUID == nil or itemGUID == 0 then
    return nil
  end
  return Server.InventoryServer:GetWeaponPropInfo(itemGUID, inGroupID, nil)
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 193-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetAllWeaponParts]
GunsmithModeBaseProcessor4Chal_truncated.GetAllWeaponParts = function(self, inGroupID, ...)
  inGroupID = self:_ResolveGroupID(inGroupID)
  return Server.InventoryServer:GetAllWeaponParts(inGroupID)
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 199-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetAllRecParts]
GunsmithModeBaseProcessor4Chal_truncated.GetAllRecParts = function(self, inGroupID, ...)
  inGroupID = self:_ResolveGroupID(inGroupID)
  return Server.InventoryServer:GetAllRecParts(inGroupID)
end

-- Original source @GunsmithModeBaseProcessor.lua, lines 205-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.ModeBase.GunsmithModeBaseProcessor4Chal<truncated>][string:GetSlot]
GunsmithModeBaseProcessor4Chal_truncated.GetSlot = function(self, slotType, inGroupID, ...)
  inGroupID = self:_ResolveGroupID(inGroupID)
  return Server.InventoryServer:GetSlot(slotType, inGroupID)
end

return GunsmithModeBaseProcessor4Chal_truncated
