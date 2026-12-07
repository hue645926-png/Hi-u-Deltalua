-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.WeaponAssemblyStruct.AssembleGunData
-- Debug source: @AssembleGunData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/WeaponAssemblyStruct/AssembleGunData.lua
-- Native chunk: module_bytecode/000129_AssembleGunData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local UGunPresetTableManager = import("GunPresetTableManager")
local UAssembleWeaponDataLibrary = import("AssembleWeaponDataLibrary")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
AssembleGunData = class("AssembleGunData", LuaObject)

function AssembleGunData:Ctor(id, gid, name, propInfo, bagId)
  self.Rec = id or 0
  self.Gid = gid or 0
  self._name = name or ""
  self.design = propInfo
  self._bagId = bagId or 0
  self.ModularDesc = nil
  self.SerieId = 0
  self.SerieName = ""
  self.row = nil
end

function AssembleGunData.CreateGunFromPresetId(PresetId)
  local PresetRow = UGunPresetTableManager.Get():GetGunByItemId(PresetId)
  local Gun = AssembleGunData.CreateGunFromGunPresetRow(PresetRow)
  return Gun
end

function AssembleGunData.CreateGunByItemBase(itemBase, bagId)
  return AssembleGunData:NewIns(itemBase.id, itemBase.gid, itemBase.name, itemBase:GetRawPropInfo(), bagId)
end

function AssembleGunData.CreateGunFromPropInfo(PropInfo, gunName)
  if gunName == nil then
    local itemRow = ItemConfigTool.GetItemConfigById(PropInfo.id)
    if itemRow == nil then
      gunName = ""
      logerror("AssembleGunData.CreateGunFromPropInfo itemRow = nil" .. PropInfo.id)
    else
      gunName = itemRow.Name
    end
  end
  return AssembleGunData:NewIns(PropInfo.id, PropInfo.gid, gunName, PropInfo)
end

function AssembleGunData.CreateGunFromGunPresetRow(Row)
  if Row.RecId == 0 then
    return nil
  end
  local Gun = AssembleGunData:NewIns()
  Gun.row = Row
  Gun.Rec = Row.RecId
  Gun.Name = Row.Name
  return Gun
end

function AssembleGunData:GetModularDesc()
  if self.ModularDesc == nil then
    if self.row then
      self.ModularDesc = UAssembleWeaponDataLibrary.GetWeaponDescFromPreset(self.row)
    elseif self.design then
      local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
      self.ModularDesc = WeaponAssemblyTool.PropInfo_To_Desc(self.design, self.ModularDesc)
    end
  end
  return self.ModularDesc
end

function AssembleGunData:SetPropInfo(propInfo)
  self.design = propInfo
  self.ModularDesc = nil
end

function AssembleGunData:GetPropInfo()
  if self.design == nil then
    self:GetModularDesc()
    local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
    self.design = WeaponAssemblyTool.Desc_To_PropInfo(self.ModularDesc)
  end
  return self.design
end

function AssembleGunData:FindChildPropInfo(guid)
  local function findProp(propInfo, guid)
    if propInfo.gid == guid then
      return propInfo
    end
    local result
    for key, component in pairs(propInfo.components) do
      local childPropInfo = component.prop_data
      result = findProp(childPropInfo, guid)
      if result then
        return result
      end
    end
    return result
  end
  
  return findProp(self.design, guid)
end

function AssembleGunData:AddPartToDesc(ParentIndexInDesc, ParentSocketId, ItemId, Guid)
end

function AssembleGunData:GetGunName()
  return self._name
end

function AssembleGunData:GetGid()
  return self.Gid
end

function AssembleGunData:GetGunRecId()
  return self.Rec
end

function AssembleGunData.GetChildPropInfoByPropInfo(propInfo)
  local result = {}
  
  local function addVisiblePropInfo(propInfo, result)
    for key, component in pairs(propInfo.components) do
      local childPropInfo = component.prop_data
      local bIsVirtualPart = UAssembleWeaponDataLibrary.IsVirutalPartItem(childPropInfo.id)
      if not bIsVirtualPart then
        table.insert(result, childPropInfo)
      end
      if childPropInfo then
        addVisiblePropInfo(childPropInfo, result)
      end
    end
  end
  
  if propInfo then
    addVisiblePropInfo(propInfo, result)
  end
  return result
end

function AssembleGunData:GetChildPropInfo()
  return AssembleGunData.GetChildPropInfoByPropInfo(self:GetPropInfo())
end

function AssembleGunData:GetBagId()
  return self._bagId
end

function AssembleGunData:GetGunLvl()
  local exp = 0
  local propinfo = self:GetPropInfo()
  if propinfo ~= nil and propinfo.weapon ~= nil then
    exp = propinfo.weapon.exp
  end
  return Server.WeaponAssemblyServer:GetWeaponLevelByExp(self.Rec, exp)
end

return AssembleGunData
