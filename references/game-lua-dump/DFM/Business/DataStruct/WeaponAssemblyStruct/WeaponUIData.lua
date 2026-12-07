-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.WeaponAssemblyStruct.WeaponUIData
-- Debug source: @WeaponUIData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/WeaponAssemblyStruct/WeaponUIData.lua
-- Native chunk: module_bytecode/000131_WeaponUIData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local WeaponUIData = class("WeaponUIData", LuaObject)

function WeaponUIData:Ctor()
  self._itemID = 0
  self._guid = 0
  self._groupID = ESlotGroup.None
  self._bagID = -1
  self._propinfo = nil
  self._bDirty = false
end

function WeaponUIData:Destroy()
  self._propinfo = nil
end

function WeaponUIData:Copy(data)
  if data == nil then
    return
  end
  self._itemID = data:GetItemID()
  self._guid = data:GetGUID()
  self._groupID = data:GetGroupID()
  self._bagID = data:GetBagID()
  self._propinfo = data:GetPropInfo()
end

function WeaponUIData:ResetFromItemBase(itemBase, inBagID, inGroupID)
  if itemBase == nil then
    return
  end
  self._itemID = itemBase.id
  self._guid = itemBase.gid
  local bagID, groupID = inBagID, inGroupID
  if inGroupID == nil or inBagID == nil then
    bagID, groupID = Server.ArmedForceServer:GetBagIDFromUIContext()
  end
  self._groupID = groupID
  self._bagID = bagID
  self._propinfo = nil
  self:GetPropInfo()
end

function WeaponUIData:SetItemID(id)
  self._itemID = id
  self:_SetDirty(true)
end

function WeaponUIData:SetGUID(id)
  self._guid = id
  self:_SetDirty(true)
end

function WeaponUIData:SetGroupID(id)
  self._groupID = id
  self:_SetDirty(true)
end

function WeaponUIData:SetBagID(id)
  self._bagID = id
  self:_SetDirty(true)
end

function WeaponUIData:GetItemID()
  return self._itemID
end

function WeaponUIData:GetGUID()
  return self._guid
end

function WeaponUIData:GetGroupID()
  return self._groupID
end

function WeaponUIData:GetBagID()
  return self._bagID
end

function WeaponUIData:GetPropInfo()
  if not self.bDirty and isvalid(self._propinfo) then
    return self._propinfo
  end
  self._propinfo = Server.InventoryServer:GetWeaponPropInfo(self._guid, self._groupID, self._bagID)
  self:_SetDirty(false)
  return self._propinfo
end

function WeaponUIData:GetWeaponName()
  local id = self:GetItemID()
  local name = ItemConfigTool.GetItemName(id)
  return name
end

function WeaponUIData:GetSkinID()
  if self._propinfo == nil or self._propinfo.weapon == nil then
    return 0
  end
  return self._propinfo.weapon.skin_id
end

function WeaponUIData:GetSkinInfo()
  local skinInfo = ItemBase.GetWeaponSkinInfoFromPropInfo(self._propinfo)
  return skinInfo
end

function WeaponUIData:GetSkinFancyColorID()
  local skinInfo = self:GetSkinInfo()
  if skinInfo == nil then
    return 0
  end
  return skinInfo.color
end

function WeaponUIData:_SetDirty(bDirty)
  self._bDirty = bDirty
end

return WeaponUIData
