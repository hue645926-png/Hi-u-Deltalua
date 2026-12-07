-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.UIDataStruct.ItemUIData
-- Debug source: @ItemUIData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/UIDataStruct/ItemUIData.lua
-- Native chunk: module_bytecode/000118_ItemUIData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ItemUIData = class("ItemUIData", Object)
EItemUIDataState = {
  Default = 0,
  Equipped = 1,
  Locked = 2
}

function ItemUIData:Ctor()
  self._id = 0
  self._guid = 0
  self._index = 0
  self._state = 0
  self._sortID = 0
  self._bFocus = false
end

function ItemUIData:Destroy()
end

function ItemUIData:Reset()
  self._id = 0
  self._guid = 0
  self._index = 0
  self._state = 0
  self._sortID = 0
  self._bFocus = false
  self:OnReset()
end

function ItemUIData:OnReset()
end

function ItemUIData:SetID(id)
  self._id = id
end

function ItemUIData:SetGUID(guid)
  self._guid = guid
end

function ItemUIData:SetIndex(index)
  self._index = index
end

function ItemUIData:SetState(state)
  if state == nil then
    return
  end
  self._state = self._state | state
end

function ItemUIData:SetReverseState(state)
  if state == nil then
    return
  end
  local mask = ~state
  self._state = self._state & mask
end

function ItemUIData:SetEquipped(bEquipped)
  if bEquipped then
    self:SetState(EItemUIDataState.Equipped)
  else
    self:SetReverseState(EItemUIDataState.Equipped)
  end
end

function ItemUIData:SetLocked(bLocked)
  if bLocked then
    self:SetState(EItemUIDataState.Locked)
  else
    self:SetReverseState(EItemUIDataState.Locked)
  end
end

function ItemUIData:BuildSortID()
end

function ItemUIData:SetSortID(id)
  self._sortID = id
end

function ItemUIData:SetFcous(bFocus)
  self._bFocus = bFocus
end

function ItemUIData:GetID()
  return self._id
end

function ItemUIData:GetGUID()
  return self._guid
end

function ItemUIData:GetIndex()
  return self._index
end

function ItemUIData:GetSortID()
  return self._sortID
end

function ItemUIData:GetFocus()
  return self._bFocus
end

function ItemUIData:GetStateEquipped()
  local result = self:GetState(EItemUIDataState.Equipped)
  return result
end

function ItemUIData:GetStateLocked()
  local result = self:GetState(EItemUIDataState.Locked)
  return result
end

function ItemUIData:GetState(state)
  if state == nil then
    return false
  end
  local flag = self._state & state > 0
  return flag
end

function ItemUIData:InternalLeftMovementBit(src, value, bit)
  src = src | value << bit
  return src
end

return ItemUIData
