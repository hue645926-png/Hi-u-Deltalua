-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArchiveModule.ArchiveField
-- Debug source: @ArchiveField.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArchiveModule/ArchiveField.lua
-- Native chunk: module_bytecode/000172_ArchiveField.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArchive)
local ArchiveField = class("ArchiveField", require("DFM.YxFramework.Managers.Module.FieldBase"))
local ArchiveLogic = require("DFM.Business.Module.ArchiveModule.Logic.ArchiveLogic")

local function xxww_(...)
  loginfo("[xxww] ", ...)
end

function ArchiveField:Ctor()
  self._buyList = {}
  self._needItemIdAndCountList = {}
end

function ArchiveField:AddItem2BuyList(item)
  table.insert(self._buyList, item)
end

function ArchiveField:GetBuyList()
  return self._buyList
end

function ArchiveField:GetPriceList()
  local finalPriceList = {}
  for k, item in ipairs(self._buyList) do
    table.insert(finalPriceList, {
      money_type = item.id,
      price = item.num,
      gid = item.gid
    })
  end
  return finalPriceList
end

function ArchiveField:ClearBuyList()
  self._buyList = {}
end

function ArchiveField:RemoveItemInBuyList(item)
  local newBuyList = {}
  for k, v in pairs(self._buyList) do
    if v ~= item then
      table.insert(newBuyList, v)
    end
  end
  self._buyList = newBuyList
end

function ArchiveField:GetLackList()
  local buyListIdAndCountList = ArchiveLogic.GetBuyListIdAndCount()
  local result = {}
  for need2BuyItemId, num in pairs(self._needItemIdAndCountList) do
    if not buyListIdAndCountList[need2BuyItemId] then
      result[need2BuyItemId] = num
    elseif num > buyListIdAndCountList[need2BuyItemId] then
      result[need2BuyItemId] = num - buyListIdAndCountList[need2BuyItemId]
    end
  end
  return result
end

function ArchiveField:SetNeedItemIdAndCountList(list)
  self._needItemIdAndCountList = list
end

function ArchiveField:GetNeedItemIdAndCountList()
  return self._needItemIdAndCountList
end

function ArchiveField:ClearNeedItemIdAndCountList()
  self._needItemIdAndCountList = {}
end

return ArchiveField
