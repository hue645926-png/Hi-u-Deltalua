-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @InsuranceSlotStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InsuranceSlotStruct = {}

-- Original source @InsuranceSlotStruct.lua, lines 4-6.
-- First live path: PRIMARY._G[string:InsuranceSlotStruct][string:Ctor].<upvalue:xxww>
InsuranceSlotStruct.InsuranceSlotStruct_Ctor = function(...)
  loginfo("[xxww] ", ...)
end

-- Original source @InsuranceSlotStruct.lua, lines 8-18.
-- First live path: PRIMARY._G[string:InsuranceSlotStruct][string:Ctor]
InsuranceSlotStruct.InsuranceSlotStruct_Ctor__L8_18 = function(self, match_id, map_id, end_time, reason, prop_array, price_array, player_seen, expires_in)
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

-- Original source @InsuranceSlotStruct.lua, lines 20-26.
-- First live path: PRIMARY._G[string:InsuranceSlotStruct][string:_InitSlot]
InsuranceSlotStruct.InsuranceSlotStruct_InitSlot = function(self, prop_array, price_array)
  self._Items = {}
  for i, Prop in ipairs(prop_array) do
    local itemBase = InsuranceItemStruct:New(Prop, price_array[i], self._matchId, self._reason, self._endTime)
    table.insert(self._Items, itemBase)
  end
end

-- Original source @InsuranceSlotStruct.lua, lines 28-30.
-- First live path: PRIMARY._G[string:InsuranceSlotStruct][string:GetLeaveTime]
InsuranceSlotStruct.InsuranceSlotStruct_GetLeaveTime = function(self)
  return self._expiresIn - (TimeUtil.GetCurrentTime() - self._createTimestamp)
end

-- Original source @InsuranceSlotStruct.lua, lines 32-34.
-- First live path: PRIMARY._G[string:InsuranceSlotStruct][string:GetAllItems]
InsuranceSlotStruct.InsuranceSlotStruct_GetAllItems = function(self)
  return self._Items
end

return InsuranceSlotStruct
