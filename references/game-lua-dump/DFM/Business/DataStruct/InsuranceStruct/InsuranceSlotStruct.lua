-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.InsuranceStruct.InsuranceSlotStruct
-- Debug source: @InsuranceSlotStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/InsuranceStruct/InsuranceSlotStruct.lua
-- Native chunk: module_bytecode/000064_InsuranceSlotStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

require("DFM.Business.DataStruct.InsuranceStruct.InsuranceItemStruct")
InsuranceSlotStruct = class("InsuranceSlotStruct", LuaObject)

local function xxww(...)
  loginfo("[xxww] ", ...)
end

function InsuranceSlotStruct:Ctor(match_id, map_id, end_time, reason, prop_array, price_array, player_seen, expires_in)
  xxww("InsuranceSlotStruct:Ctor")
  self._matchId = match_id
  self._mapId = map_id
  self._endTime = end_time
  self._reason = reason
  self._playerSeen = player_seen
  self._expiresIn = expires_in
  self._createTimestamp = TimeUtil.GetCurrentTime()
  self:_InitSlot(prop_array, price_array)
end

function InsuranceSlotStruct:_InitSlot(prop_array, price_array)
  self._Items = {}
  for i, Prop in ipairs(prop_array) do
    local itemBase = InsuranceItemStruct:New(Prop, price_array[i], self._matchId, self._reason, self._endTime)
    table.insert(self._Items, itemBase)
  end
end

function InsuranceSlotStruct:GetLeaveTime()
  return self._expiresIn - (TimeUtil.GetCurrentTime() - self._createTimestamp)
end

function InsuranceSlotStruct:GetAllItems()
  return self._Items
end

return InsuranceSlotStruct
