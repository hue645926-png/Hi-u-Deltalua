-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.CurrencyStruct.CurrencyServerStruct
-- Debug source: @CurrencyServerStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/CurrencyStruct/CurrencyServerStruct.lua
-- Native chunk: module_bytecode/000045_CurrencyServerStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local CurrencyServerStruct = class("CurrencyServerStruct", LuaObject)

function CurrencyServerStruct:Ctor(id)
  self.id = id or 0
  self.delta = 0
  self.num = 0
  self.last_update_time = 0
  self.exchangeItemId = 0
  self.exchangeRatio = 0
  self.numLimit = 0
end

function CurrencyServerStruct:InitNum(num, last_update_time)
  self.num = num or 0
  self.last_update_time = last_update_time or 0
end

function CurrencyServerStruct:OnUpdateNum(delta, num)
  self.delta = delta or 0
  self.num = num or 0
end

function CurrencyServerStruct:GetNum()
  if (self.id == ECurrencyItemId.BindDiamond or self.id == ECurrencyItemId.Diamond) and self.num < 0 then
    return 0
  end
  return self.num
end

function CurrencyServerStruct:GetRealNum()
  return self.num
end

function CurrencyServerStruct:GetNumLimit()
  return self.numLimit
end

function CurrencyServerStruct:GetDelta()
  return self.delta
end

function CurrencyServerStruct:SetExchangeInfo(info)
  if info ~= nil and info.rules ~= nil then
    local rule = info.rules[1]
    if rule then
      self.exchangeItemId = rule.item_id or 0
      self.exchangeRatio = rule.ratio or 0
    end
  end
end

function CurrencyServerStruct:SetLimitInfo(limit)
  self.numLimit = limit or 0
end

function CurrencyServerStruct:GetExchangeInfo()
  return self.exchangeItemId, self.exchangeRatio
end

return CurrencyServerStruct
