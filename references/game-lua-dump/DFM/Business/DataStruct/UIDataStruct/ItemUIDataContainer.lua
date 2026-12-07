-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.UIDataStruct.ItemUIDataContainer
-- Debug source: @ItemUIDataContainer.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/UIDataStruct/ItemUIDataContainer.lua
-- Native chunk: module_bytecode/000119_ItemUIDataContainer.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local RecycleContainer = require("DFM.Business.DataStruct.Container.RecycleContainer")
local ItemUIDataContainer = class("ItemUIDataContainer", RecycleContainer)

function ItemUIDataContainer:SortFromSortID(bAscending)
  bAscending = setdefault(bAscending, false)
  for _, value in ipairs(self._alloced) do
    safecall(value.BuildSortID, value)
  end
  local fsortfunc
  if bAscending then
    function fsortfunc(a, b)
      return a:GetSortID() < b:GetSortID()
    end
  else
    function fsortfunc(a, b)
      return a:GetSortID() > b:GetSortID()
    end
  end
  table.sort(self._alloced, fsortfunc)
  self:ResetIndex()
end

function ItemUIDataContainer:ResetIndex()
  for index, value in ipairs(self._alloced) do
    value:SetIndex(index)
  end
end

function ItemUIDataContainer:SetFocusFromIndex(inIndex)
  for index, value in ipairs(self._alloced) do
    local focus = index == inIndex
    value:SetFcous(focus)
  end
end

function ItemUIDataContainer:SetFocusFromID(id)
  for _, value in ipairs(self._alloced) do
    local focus = value:GetID() == id
    value:SetFcous(focus)
  end
end

function ItemUIDataContainer:SetFocusFromGUID(guid)
  for _, value in ipairs(self._alloced) do
    local focus = value:GetGUID() == guid
    value:SetFcous(focus)
  end
end

function ItemUIDataContainer:ContainsFromGUID(guid)
  for _, value in ipairs(self._alloced) do
    local contains = value:GetGUID() == guid
    if contains then
      return true, value
    end
  end
  return false, nil
end

function ItemUIDataContainer:ContainsFromID(id)
  for _, value in ipairs(self._alloced) do
    local contains = value:GetID() == id
    if contains then
      return true, value
    end
  end
  return false, nil
end

function ItemUIDataContainer:GetLast()
  local index = #self._alloced
  return self._alloced[index]
end

return ItemUIDataContainer
