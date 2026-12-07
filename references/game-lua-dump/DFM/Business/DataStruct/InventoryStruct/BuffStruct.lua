-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.InventoryStruct.BuffStruct
-- Debug source: @BuffStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/InventoryStruct/BuffStruct.lua
-- Native chunk: module_bytecode/000066_BuffStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

BuffStruct = class("BuffStruct", LuaObject)

function BuffStruct:Ctor(PbBuffInfo)
  self.BuffId = PbBuffInfo.type
  self.BodyPart = PbBuffInfo.body_part
end

function BuffStruct:IsDebuff()
  return self.BuffId == EAttrBuffType.EAttrBuffType_Bleeding or self.BuffId == EAttrBuffType.EAttrBuffType_Fracture or self.BuffId == EAttrBuffType.EAttrBuffType_Pain
end

function BuffStruct:CanBeHealByItem(Item)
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
