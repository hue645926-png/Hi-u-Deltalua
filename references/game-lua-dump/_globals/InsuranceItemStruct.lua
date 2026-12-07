-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @InsuranceItemStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InsuranceItemStruct = {}

-- Original source @InsuranceItemStruct.lua, lines 3-5.
-- First live path: PRIMARY._G[string:InsuranceItemStruct][string:Ctor].<upvalue:xxww>
InsuranceItemStruct.InsuranceItemStruct_Ctor = function(...)
  loginfo("[xxww] ", ...)
end

-- Original source @InsuranceItemStruct.lua, lines 7-16.
-- First live path: PRIMARY._G[string:InsuranceItemStruct][string:Ctor]
InsuranceItemStruct.InsuranceItemStruct_Ctor__L7_16 = function(self, Prop, Price, match_id, reason, endTime)
  self._prop = Prop
  self._price = Price or 0
  xxww("InsuranceItemStruct:Ctor self._price ", self._price.selling_price.price)
  self._matchId = match_id
  self._bandType = Prop.bind_type
  self._reason = reason
  self._endTime = endTime
  self:_InitItem(Prop)
end

-- Original source @InsuranceItemStruct.lua, lines 18-34.
-- First live path: PRIMARY._G[string:InsuranceItemStruct][string:_InitItem]
InsuranceItemStruct.InsuranceItemStruct_InitItem = function(self, prop)
  local propInfo = prop
  if propInfo.gid == 0 then
    propInfo.gid = GetGid()
  end
  if self.item == nil then
    local NewItem = ItemBase:New(prop.id, prop.num, propInfo.gid, false)
    NewItem:SetRawPropInfo(propInfo)
    self.item = NewItem
  else
    self.item:SetRawPropInfo(propInfo)
  end
  xxww("InsuranceItemStruct:_InitItem itemid ", self.item.id)
  self._name = self.item.name
  self._shortName = self.item.shortName
  self._gid = self.item.gid
end

-- Original source @InsuranceItemStruct.lua, lines 36-42.
-- First live path: PRIMARY._G[string:InsuranceItemStruct][string:GetSampleItem]
InsuranceItemStruct.InsuranceItemStruct_GetSampleItem = function(self)
  local tItem = ItemBase:NewIns(self.item.id, 1, self.item.gid)
  local tPropinfo = clone(self.item:GetRawPropInfo())
  tPropinfo.num = 1
  tItem:SetRawPropInfo(tPropinfo)
  return tItem
end

-- Original source @InsuranceItemStruct.lua, lines 44-46.
-- First live path: PRIMARY._G[string:InsuranceItemStruct][string:GetTotalSellPrice]
InsuranceItemStruct.InsuranceItemStruct_GetTotalSellPrice = function(self)
  return self._price.selling_price.price
end

return InsuranceItemStruct
