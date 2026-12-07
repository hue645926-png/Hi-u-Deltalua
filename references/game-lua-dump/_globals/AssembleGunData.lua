-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @AssembleGunData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssembleGunData = {}

-- Original source @AssembleGunData.lua, lines 11-25.
-- First live path: PRIMARY._G[string:AssembleGunData][string:Ctor]
AssembleGunData.AssembleGunData_Ctor = function(self, id, gid, name, propInfo, bagId)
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

-- Original source @AssembleGunData.lua, lines 27-32.
-- First live path: PRIMARY._G[string:AssembleGunData][string:CreateGunFromPresetId]
AssembleGunData.AssembleGunData_CreateGunFromPresetId = function(PresetId)
  local PresetRow = UGunPresetTableManager.Get():GetGunByItemId(PresetId)
  local Gun = AssembleGunData.CreateGunFromGunPresetRow(PresetRow)
  return Gun
end

-- Original source @AssembleGunData.lua, lines 35-37.
-- First live path: PRIMARY._G[string:AssembleGunData][string:CreateGunByItemBase]
AssembleGunData.AssembleGunData_CreateGunByItemBase = function(itemBase, bagId)
  return AssembleGunData:NewIns(itemBase.id, itemBase.gid, itemBase.name, itemBase:GetRawPropInfo(), bagId)
end

-- Original source @AssembleGunData.lua, lines 40-51.
-- First live path: PRIMARY._G[string:AssembleGunData][string:CreateGunFromPropInfo]
AssembleGunData.AssembleGunData_CreateGunFromPropInfo = function(PropInfo, gunName)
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

-- Original source @AssembleGunData.lua, lines 54-64.
-- First live path: PRIMARY._G[string:AssembleGunData][string:CreateGunFromGunPresetRow]
AssembleGunData.AssembleGunData_CreateGunFromGunPresetRow = function(Row)
  if Row.RecId == 0 then
    return nil
  end
  local Gun = AssembleGunData:NewIns()
  Gun.row = Row
  Gun.Rec = Row.RecId
  Gun.Name = Row.Name
  return Gun
end

-- Original source @AssembleGunData.lua, lines 66-77.
-- First live path: PRIMARY._G[string:AssembleGunData][string:GetModularDesc]
AssembleGunData.AssembleGunData_GetModularDesc = function(self)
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

-- Original source @AssembleGunData.lua, lines 79-82.
-- First live path: PRIMARY._G[string:AssembleGunData][string:SetPropInfo]
AssembleGunData.AssembleGunData_SetPropInfo = function(self, propInfo)
  self.design = propInfo
  self.ModularDesc = nil
end

-- Original source @AssembleGunData.lua, lines 84-91.
-- First live path: PRIMARY._G[string:AssembleGunData][string:GetPropInfo]
AssembleGunData.AssembleGunData_GetPropInfo = function(self)
  if self.design == nil then
    self:GetModularDesc()
    local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
    self.design = WeaponAssemblyTool.Desc_To_PropInfo(self.ModularDesc)
  end
  return self.design
end

-- Original source @AssembleGunData.lua, lines 93-111.
-- First live path: PRIMARY._G[string:AssembleGunData][string:FindChildPropInfo]
AssembleGunData.AssembleGunData_FindChildPropInfo = function(self, guid)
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

-- Original source @AssembleGunData.lua, lines 114-116.
-- First live path: PRIMARY._G[string:AssembleGunData][string:AddPartToDesc]
AssembleGunData.AssembleGunData_AddPartToDesc = function(self, ParentIndexInDesc, ParentSocketId, ItemId, Guid)
end

-- Original source @AssembleGunData.lua, lines 119-121.
-- First live path: PRIMARY._G[string:AssembleGunData][string:GetGunName]
AssembleGunData.AssembleGunData_GetGunName = function(self)
  return self._name
end

-- Original source @AssembleGunData.lua, lines 123-125.
-- First live path: PRIMARY._G[string:AssembleGunData][string:GetGid]
AssembleGunData.AssembleGunData_GetGid = function(self)
  return self.Gid
end

-- Original source @AssembleGunData.lua, lines 127-129.
-- First live path: PRIMARY._G[string:AssembleGunData][string:GetGunRecId]
AssembleGunData.AssembleGunData_GetGunRecId = function(self)
  return self.Rec
end

-- Original source @AssembleGunData.lua, lines 131-149.
-- First live path: PRIMARY._G[string:AssembleGunData][string:GetChildPropInfoByPropInfo]
AssembleGunData.AssembleGunData_GetChildPropInfoByPropInfo = function(propInfo)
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

-- Original source @AssembleGunData.lua, lines 152-154.
-- First live path: PRIMARY._G[string:AssembleGunData][string:GetChildPropInfo]
AssembleGunData.AssembleGunData_GetChildPropInfo = function(self)
  return AssembleGunData.GetChildPropInfoByPropInfo(self:GetPropInfo())
end

-- Original source @AssembleGunData.lua, lines 156-158.
-- First live path: PRIMARY._G[string:AssembleGunData][string:GetBagId]
AssembleGunData.AssembleGunData_GetBagId = function(self)
  return self._bagId
end

-- Original source @AssembleGunData.lua, lines 160-167.
-- First live path: PRIMARY._G[string:AssembleGunData][string:GetGunLvl]
AssembleGunData.AssembleGunData_GetGunLvl = function(self)
  local exp = 0
  local propinfo = self:GetPropInfo()
  if propinfo ~= nil and propinfo.weapon ~= nil then
    exp = propinfo.weapon.exp
  end
  return Server.WeaponAssemblyServer:GetWeaponLevelByExp(self.Rec, exp)
end

return AssembleGunData
