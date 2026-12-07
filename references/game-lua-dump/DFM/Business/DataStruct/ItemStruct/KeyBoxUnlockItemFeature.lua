-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.KeyBoxUnlockItemFeature
-- Debug source: @KeyBoxUnlockItemFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/KeyBoxUnlockItemFeature.lua
-- Native chunk: module_bytecode/000084_KeyBoxUnlockItemFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local KeyBoxUnlockItemFeature = class("KeyBoxUnlockItemFeature", FeatureBase)

local function log(...)
  loginfo("[KeyBoxUnlockItemFeature]", ...)
end

function KeyBoxUnlockItemFeature:Ctor()
  self._featureType = EFeatureType.KeyBoxUnlockItem
  self.unlockMapId = 0
  self.unlockSlotLvl = 0
  self.unlockSlotNum = 0
end

function KeyBoxUnlockItemFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
  local config = ItemConfigTool.GetKeyBoxUnlockItemRowById(id)
  if config then
    self.unlockMapId = config.MapID
    self.unlockSlotLvl = config.SlotLevel
    self.unlockSlotNum = config.UnlockSlotNum
  end
end

function KeyBoxUnlockItemFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
end

function KeyBoxUnlockItemFeature:InitFromCppInfo(cppInfo)
  FeatureBase.InitFromCppInfo(self, cppInfo)
end

function KeyBoxUnlockItemFeature:GetUnlockMapName()
  local rawMapTable = Facade.TableManager:GetTable("MapConfig")
  for rowName, mapConfig in pairs(rawMapTable) do
    local mapId = tonumber(mapConfig.MapID)
    if mapId == self.unlockMapId then
      return mapConfig.DisplayName
    end
  end
  return "None"
end

return KeyBoxUnlockItemFeature
