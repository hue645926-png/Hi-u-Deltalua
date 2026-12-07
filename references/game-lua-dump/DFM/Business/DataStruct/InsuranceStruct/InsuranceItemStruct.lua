-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.InsuranceStruct.InsuranceItemStruct
-- Debug source: @InsuranceItemStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/InsuranceStruct/InsuranceItemStruct.lua
-- Native chunk: module_bytecode/000063_InsuranceItemStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

InsuranceItemStruct = class("InsuranceItemStruct", LuaObject)

local function xxww(...)
  loginfo("[xxww] ", ...)
end

function InsuranceItemStruct:Ctor(Prop, Price, match_id, reason, endTime)
  self._prop = Prop
  self._price = Price or 0
  xxww("InsuranceItemStruct:Ctor self._price ", self._price.selling_price.price)
  self._matchId = match_id
  self._bandType = Prop.bind_type
  self._reason = reason
  self._endTime = endTime
  self:_InitItem(Prop)
end

function InsuranceItemStruct:_InitItem(prop)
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

function InsuranceItemStruct:GetSampleItem()
  local tItem = ItemBase:NewIns(self.item.id, 1, self.item.gid)
  local tPropinfo = clone(self.item:GetRawPropInfo())
  tPropinfo.num = 1
  tItem:SetRawPropInfo(tPropinfo)
  return tItem
end

function InsuranceItemStruct:GetTotalSellPrice()
  return self._price.selling_price.price
end

return InsuranceItemStruct
