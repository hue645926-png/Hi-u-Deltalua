-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.InventoryStruct.AttributeStruct
-- Debug source: @AttributeStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/InventoryStruct/AttributeStruct.lua
-- Native chunk: module_bytecode/000065_AttributeStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

AttributeStruct = class("AttributeStruct", LuaObject)

function AttributeStruct:Ctor(PartId)
  self.BodyPart = PartId
  self.Buffs = {}
end

function AttributeStruct:InitAttribute(CurValue, MaxValue)
  self.CurValue = CurValue
  self.MaxValue = MaxValue
end

function AttributeStruct:SetCurValue(CurValue)
  self.CurValue = CurValue
end

function AttributeStruct:SetMaxValue(MaxValue)
  self.MaxValue = MaxValue
end

function AttributeStruct:AddBuff(Buff)
  table.insert(self.Buffs, Buff)
end

function AttributeStruct:ClearBuffs()
  self.Buffs = {}
end

function AttributeStruct:GetDamage()
  return self.MaxValue - self.CurValue
end

function AttributeStruct:IsDamaged()
  return self:GetDamage() ~= 0
end

return AttributeStruct
