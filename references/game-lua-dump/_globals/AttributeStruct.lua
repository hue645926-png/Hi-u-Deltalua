-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @AttributeStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AttributeStruct = {}

-- Original source @AttributeStruct.lua, lines 6-10.
-- First live path: PRIMARY._G[string:AttributeStruct][string:Ctor]
AttributeStruct.AttributeStruct_Ctor = function(self, PartId)
  self.BodyPart = PartId
  self.Buffs = {}
end

-- Original source @AttributeStruct.lua, lines 12-15.
-- First live path: PRIMARY._G[string:AttributeStruct][string:InitAttribute]
AttributeStruct.AttributeStruct_InitAttribute = function(self, CurValue, MaxValue)
  self.CurValue = CurValue
  self.MaxValue = MaxValue
end

-- Original source @AttributeStruct.lua, lines 17-19.
-- First live path: PRIMARY._G[string:AttributeStruct][string:SetCurValue]
AttributeStruct.AttributeStruct_SetCurValue = function(self, CurValue)
  self.CurValue = CurValue
end

-- Original source @AttributeStruct.lua, lines 21-23.
-- First live path: PRIMARY._G[string:AttributeStruct][string:SetMaxValue]
AttributeStruct.AttributeStruct_SetMaxValue = function(self, MaxValue)
  self.MaxValue = MaxValue
end

-- Original source @AttributeStruct.lua, lines 26-28.
-- First live path: PRIMARY._G[string:AttributeStruct][string:AddBuff]
AttributeStruct.AttributeStruct_AddBuff = function(self, Buff)
  table.insert(self.Buffs, Buff)
end

-- Original source @AttributeStruct.lua, lines 31-33.
-- First live path: PRIMARY._G[string:AttributeStruct][string:ClearBuffs]
AttributeStruct.AttributeStruct_ClearBuffs = function(self)
  self.Buffs = {}
end

-- Original source @AttributeStruct.lua, lines 35-37.
-- First live path: PRIMARY._G[string:AttributeStruct][string:GetDamage]
AttributeStruct.AttributeStruct_GetDamage = function(self)
  return self.MaxValue - self.CurValue
end

-- Original source @AttributeStruct.lua, lines 39-41.
-- First live path: PRIMARY._G[string:AttributeStruct][string:IsDamaged]
AttributeStruct.AttributeStruct_IsDamaged = function(self)
  return self:GetDamage() ~= 0
end

return AttributeStruct
