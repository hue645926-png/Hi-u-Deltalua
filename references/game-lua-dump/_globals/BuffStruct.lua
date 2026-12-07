-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @BuffStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BuffStruct = {}

-- Original source @BuffStruct.lua, lines 5-8.
-- First live path: PRIMARY._G[string:BuffStruct][string:Ctor]
BuffStruct.BuffStruct_Ctor = function(self, PbBuffInfo)
  self.BuffId = PbBuffInfo.type
  self.BodyPart = PbBuffInfo.body_part
end

-- Original source @BuffStruct.lua, lines 11-15.
-- First live path: PRIMARY._G[string:BuffStruct][string:IsDebuff]
BuffStruct.BuffStruct_IsDebuff = function(self)
  return self.BuffId == EAttrBuffType.EAttrBuffType_Bleeding or self.BuffId == EAttrBuffType.EAttrBuffType_Fracture or self.BuffId == EAttrBuffType.EAttrBuffType_Pain
end

-- Original source @BuffStruct.lua, lines 19-27.
-- First live path: PRIMARY._G[string:BuffStruct][string:CanBeHealByItem]
BuffStruct.BuffStruct_CanBeHealByItem = function(self, Item)
  local healthFeature = Item:GetFeature(EFeatureType.Health)
  if not healthFeature or not healthFeature:IsMedicine() then
    return false
  end
  if table.indexof(healthFeature and healthFeature.removeBuffs, self.BuffId) > 0 then
    return true
  else
    return false
  end
end

return BuffStruct
