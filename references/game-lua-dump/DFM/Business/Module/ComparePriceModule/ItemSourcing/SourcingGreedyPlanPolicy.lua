-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingGreedyPlanPolicy
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SourcingGreedyPlanPolicy = {}

-- Original source =?, lines 16-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingGreedyPlanPolicy]
SourcingGreedyPlanPolicy.recovered_function = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
  L2_1 = {}
  L3_1 = {}
  if A0_1 == nil then
    L4_1 = L2_1
    L5_1 = L3_1
    return L4_1, L5_1
  end
  L4_1 = {}
  L5_1 = ipairs
  L6_1 = A1_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L11_1 = L9_1
    L10_1 = L9_1.GetProviderType
    L10_1 = L10_1(L11_1)
    L4_1[L10_1] = L9_1
  end
  L5_1 = {}
  L6_1 = ipairs
  L7_1 = A0_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = tostring
    L12_1 = L10_1.id
    L11_1 = L11_1(L12_1)
    L12_1 = "_"
    L13_1 = tostring
    L14_1 = L10_1.durabilityLvl
    if not L14_1 then
      L14_1 = ""
    end
    L13_1 = L13_1(L14_1)
    L11_1 = L11_1 .. L12_1 .. L13_1
    L12_1 = L5_1[L11_1]
    if not L12_1 then
      L12_1 = _UPVALUE1_.CollectQuotes
      L13_1 = L10_1.id
      L14_1 = A1_1
      L15_1 = L10_1.durabilityLvl
      L12_1 = L12_1(L13_1, L14_1, L15_1)
      L5_1[L11_1] = L12_1
    end
  end
  L6_1 = ipairs
  L7_1 = A0_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = L10_1.id
    L12_1 = L10_1.num
    L13_1 = tostring
    L14_1 = L11_1
    L13_1 = L13_1(L14_1)
    L14_1 = "_"
    L15_1 = tostring
    L16_1 = L10_1.durabilityLvl
    if not L16_1 then
      L16_1 = ""
    end
    L15_1 = L15_1(L16_1)
    L13_1 = L13_1 .. L14_1 .. L15_1
    L14_1 = L10_1.quoteFilter
    if not L14_1 then
      L14_1 = _UPVALUE1_.DefaultShopQuoteFilter
    end
    L15_1 = _UPVALUE1_.FilterQuotes
    L16_1 = L5_1[L13_1]
    L17_1 = L14_1
    L15_1 = L15_1(L16_1, L17_1)
    L16_1 = _UPVALUE1_.SortQuotes
    L17_1 = L15_1
    L16_1(L17_1)
    L16_1 = nil
    L17_1 = _UPVALUE1_.GreedyAssign
    L18_1 = L11_1
    L19_1 = L12_1
    L20_1 = L15_1
    L21_1 = L4_1
    L17_1, L18_1 = L17_1(L18_1, L19_1, L20_1, L21_1)
    L12_1 = L18_1
    L16_1 = L17_1
    L17_1 = ipairs
    L18_1 = L16_1
    L17_1, L18_1, L19_1 = L17_1(L18_1)
    for L20_1, L21_1 in L17_1, L18_1, L19_1 do
      L22_1 = table
      L22_1 = L22_1.insert
      L23_1 = L2_1
      L24_1 = L21_1
      L22_1(L23_1, L24_1)
    end
    if 0 < L12_1 then
      L17_1 = table
      L17_1 = L17_1.insert
      L18_1 = L3_1
      L19_1 = {}
      L19_1.id = L11_1
      L19_1.num = L12_1
      L17_1(L18_1, L19_1)
    end
  end
  L6_1 = L2_1
  L7_1 = L3_1
  return L6_1, L7_1
end

return SourcingGreedyPlanPolicy
