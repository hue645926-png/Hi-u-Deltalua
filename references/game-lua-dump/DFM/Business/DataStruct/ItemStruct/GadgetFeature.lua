-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.GadgetFeature
-- Debug source: @GadgetFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/GadgetFeature.lua
-- Native chunk: module_bytecode/000078_GadgetFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local EItemState = import("EItemState")
local GadgetFeature = class("GadgetFeature", FeatureBase)

function GadgetFeature:Ctor()
  self._featureType = EFeatureType.GadgetItem
  self._itemUsingState = EItemState.ItemState_None
  self._useFinishTime = -1
  self._preUseAnimSeconds = 0
  self.curDurability = 0
  self.maxDurability = 0
end

function GadgetFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
end

function GadgetFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
end

return GadgetFeature
