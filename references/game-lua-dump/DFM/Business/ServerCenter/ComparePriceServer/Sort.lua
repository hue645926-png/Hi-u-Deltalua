-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ComparePriceServer
-- Debug sources: @Sort.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ComparePriceServer = {}

-- Original source @Sort.lua, lines 110-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:PurchaseItemSortProxyCompare>.<upvalue:threeWayComp>.<upvalue:threeWayFuncList>[number:1]
ComparePriceServer.DoSOLChallengeCheapBuy = function(a, b)
  if lessFunc(a, b) then
    return Sort.ThreeWayCompResult.LESS
  end
  if lessFunc(b, a) then
    return Sort.ThreeWayCompResult.GREATER
  end
  return Sort.ThreeWayCompResult.EQUAL
end

-- Original source @Sort.lua, lines 118-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:PurchaseItemSortProxyCompare>
ComparePriceServer.DoSOLChallengeCheapBuy__L118_118 = function(a, b)
  return threeWayComp(a, b) == Sort.ThreeWayCompResult.LESS
end

-- Original source @Sort.lua, lines 152-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:PurchaseItemSortProxyCompare>.<upvalue:threeWayComp>
ComparePriceServer.DoSOLChallengeCheapBuy__L152_162 = function(a, b)
  for _, comparator in ipairs(threeWayFuncList) do
    local result = comparator(a, b)
    if result ~= Sort.ThreeWayCompResult.EQUAL then
      return result
    end
  end
  return Sort.ThreeWayCompResult.EQUAL
end

-- Original source @Sort.lua, lines 185-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:PurchaseItemSortProxyCompare>.<upvalue:threeWayComp>.<upvalue:threeWayFuncList>[number:2].<upvalue:lessFunc>
ComparePriceServer.DoSOLChallengeCheapBuy__L185_201 = function(x, y)
  local tokenX = NormalizeToken(tokenFunc(x))
  local tokenY = NormalizeToken(tokenFunc(y))
  if bInvert then
    tokenX, tokenY = tokenY, tokenX
  end
  local less
  if optfTokenLess then
    less = optfTokenLess(tokenX, tokenY)
  else
    less = tokenX < tokenY
  end
  return less
end

-- Original source @Sort.lua, lines 225-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:PurchaseItemSortProxyCompare>.<upvalue:threeWayComp>.<upvalue:threeWayFuncList>[number:2].<upvalue:lessFunc>.<upvalue:tokenFunc>
ComparePriceServer.DoSOLChallengeCheapBuy__L225_225 = function(x)
  return x[fieldKey]
end

-- Original source @Sort.lua, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:PurchaseItemSortProxyCompare>.<upvalue:threeWayComp>.<upvalue:threeWayFuncList>[number:1].<upvalue:lessFunc>
ComparePriceServer.DoSOLChallengeCheapBuy__L237_239 = function(a, b)
  return fBool(a) and not fBool(b)
end

return ComparePriceServer
