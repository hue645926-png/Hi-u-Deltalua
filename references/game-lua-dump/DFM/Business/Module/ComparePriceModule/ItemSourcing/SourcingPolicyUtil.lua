-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPolicyUtil
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SourcingPolicyUtil = {}

-- Original source =?, lines 28-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPolicyUtil][string:EvaluateQuote]
SourcingPolicyUtil.EvaluateQuote = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.providerType
  L2_1 = Inventory
  if L1_1 == L2_1 then
    L2_1 = 0
    return L2_1
  end
  L2_1 = Shop
  if L1_1 ~= L2_1 then
    L2_1 = Auction
    if L1_1 ~= L2_1 then
      goto lbl_19
    end
  end
  L2_1 = A0_1.unitPrice
  if not L2_1 then
    L2_1 = _UPVALUE1_.math
    L2_1 = L2_1.huge
  end
  do return L2_1 end
  ::lbl_19::
  L2_1 = Exchange
  if L1_1 == L2_1 then
    L2_1 = _UPVALUE2_.EstimateExchangeCost
    L3_1 = A0_1
    return L2_1(L3_1)
  end
  L2_1 = InGamePickup
  if L1_1 == L2_1 then
    L2_1 = _UPVALUE1_.math
    L2_1 = L2_1.huge
    return L2_1
  end
  L2_1 = _UPVALUE1_.math
  L2_1 = L2_1.huge
  return L2_1
end

-- Original source =?, lines 62-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPolicyUtil][string:EstimateExchangeCost]
SourcingPolicyUtil.EstimateExchangeCost = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = A0_1.costList
  if L1_1 ~= nil then
    L2_1 = #L1_1
    if L2_1 ~= 0 then
      goto lbl_10
    end
  end
  L2_1 = math
  L2_1 = L2_1.huge
  do return L2_1 end
  ::lbl_10::
  L2_1 = 0
  L3_1 = ipairs
  L4_1 = L1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = Module
    L8_1 = L8_1.ComparePrice
    L9_1 = L8_1
    L8_1 = L8_1.SimpleComparePrice
    L10_1 = L7_1.itemId
    L8_1, L9_1 = L8_1(L9_1, L10_1)
    if L9_1 and 0 < L9_1 then
      L10_1 = L7_1.num
      L10_1 = L10_1 * L9_1
      L2_1 = L2_1 + L10_1
    else
      L10_1 = math
      L10_1 = L10_1.huge
      return L10_1
    end
  end
  L3_1 = A0_1.exchangeYield
  if not L3_1 then
    L3_1 = 1
  end
  if L3_1 <= 0 then
    L4_1 = math
    L4_1 = L4_1.huge
    return L4_1
  end
  L4_1 = math
  L4_1 = L4_1.ceil
  L5_1 = L2_1 / L3_1
  return L4_1(L5_1)
end

-- Original source =?, lines 102-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPolicyUtil][string:FilterQuotes]
SourcingPolicyUtil.FilterQuotes = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if A1_1 == nil then
    return A0_1
  end
  L2_1 = {}
  L3_1 = ipairs
  L4_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = A1_1
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 then
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = L2_1
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
    end
  end
  return L2_1
end

-- Original source =?, lines 123-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPolicyUtil][string:DefaultShopQuoteFilter]
SourcingPolicyUtil.DefaultShopQuoteFilter = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.providerType
  L2_1 = Shop
  if L1_1 ~= L2_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = _UPVALUE1_.GetEffectiveCurrencyType
  L1_1 = L1_1()
  L2_1 = A0_1.currencyType
  L2_1 = L2_1 == L1_1
  return L2_1
end

-- Original source =?, lines 134-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPolicyUtil][string:GetEffectiveCurrencyType]
SourcingPolicyUtil.GetEffectiveCurrencyType = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.LobbySOLChallenge
  L1_1 = L0_1
  L0_1 = L0_1.CheckInSOLChallengeMode
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L1_1 = ECurrencyClientType
    L1_1 = L1_1.SOLChallengeCoin
    return L1_1
  end
  L1_1 = ECurrencyClientType
  L1_1 = L1_1.OnlyUnBind
  return L1_1
end

-- Original source =?, lines 153-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPolicyUtil][string:CollectQuotes]
SourcingPolicyUtil.CollectQuotes = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L3_1 = {}
  L4_1 = ipairs
  L5_1 = A1_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L10_1 = L8_1
    L9_1 = L8_1.QueryQuotes
    L11_1 = A0_1
    L9_1 = L9_1(L10_1, L11_1)
    L10_1 = ipairs
    L11_1 = L9_1
    L10_1, L11_1, L12_1 = L10_1(L11_1)
    for L13_1, L14_1 in L10_1, L11_1, L12_1 do
      if A2_1 ~= nil then
        L15_1 = L14_1.durabilityLvl
        if L15_1 ~= nil then
          L15_1 = L14_1.durabilityLvl
          if L15_1 ~= A2_1 then
            goto lbl_26
          end
        end
      end
      L15_1 = table
      L15_1 = L15_1.insert
      L16_1 = L3_1
      L17_1 = L14_1
      L15_1(L16_1, L17_1)
      ::lbl_26::
    end
  end
  return L3_1
end

-- Original source =?, lines 174-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPolicyUtil][string:SortQuotes]
SourcingPolicyUtil.SortQuotes = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = {}
  L2_1 = ipairs
  L3_1 = A0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE1_.EvaluateQuote
    L8_1 = L6_1
    L7_1 = L7_1(L8_1)
    L1_1[L5_1] = L7_1
  end
  L2_1 = {}
  L3_1 = 1
  L4_1 = #A0_1
  L5_1 = 1
  for L6_1 = L3_1, L4_1, L5_1 do
    L2_1[L6_1] = L6_1
  end
  L3_1 = Module
  L3_1 = L3_1.Currency
  L4_1 = L3_1
  L3_1 = L3_1.GetNumByItemId
  L5_1 = ECurrencyItemId
  L5_1 = L5_1.UnBindBankNote
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = table
  L4_1 = L4_1.sort
  L5_1 = L2_1

  function L6_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
    L2_2 = A0_1[A0_2]
    L3_2 = A0_1[A1_2]
    L4_2 = L2_2.providerType
    L5_2 = _UPVALUE1_.Inventory
    L4_2 = L4_2 == L5_2
    L5_2 = L3_2.providerType
    L6_2 = _UPVALUE1_.Inventory
    L5_2 = L5_2 == L6_2
    if L4_2 ~= L5_2 then
      return L4_2
    end
    L6_2 = L2_2.isUnlocked
    L7_2 = L3_2.isUnlocked
    if L6_2 ~= L7_2 then
      return L6_2
    end
    L8_2 = _UPVALUE2_[A0_2]
    L9_2 = _UPVALUE2_[A1_2]
    if L8_2 ~= L9_2 then
      L10_2 = L8_2 < L9_2
      return L10_2
    end
    L10_2 = _UPVALUE3_
    if 0 < L10_2 then
      L10_2 = L2_2.providerType
      L11_2 = _UPVALUE1_.Auction
      L10_2 = L10_2 == L11_2
      L11_2 = L3_2.providerType
      L12_2 = _UPVALUE1_.Auction
      L11_2 = L11_2 == L12_2
      if L10_2 ~= L11_2 then
        return L10_2
      end
    end
    L10_2 = L2_2.availableCount
    L11_2 = L3_2.availableCount
    L12_2 = L10_2 < L11_2
    return L12_2
  end

  L4_1(L5_1, L6_1)
  L4_1 = {}
  L5_1 = ipairs
  L6_1 = L2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = table
    L10_1 = L10_1.insert
    L11_1 = L4_1
    L12_1 = A0_1[L9_1]
    L10_1(L11_1, L12_1)
  end
  L5_1 = ipairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    A0_1[L8_1] = L9_1
  end
end

-- Original source =?, lines 254-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPolicyUtil][string:GreedyAssign]
SourcingPolicyUtil.GreedyAssign = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L4_1 = {}
  L5_1 = ipairs
  L6_1 = A2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    if A1_1 <= 0 then
      break
    end
    L10_1 = L9_1.providerType
    L11_1 = _UPVALUE1_.Inventory
    L10_1 = L10_1 == L11_1
    L11_1 = L9_1.providerType
    L12_1 = _UPVALUE1_.InGamePickup
    L11_1 = L11_1 == L12_1
    L12_1 = L9_1.isUnlocked
    if L12_1 or L10_1 or L11_1 then
      L12_1 = L9_1.availableCount
      if not (L12_1 <= 0) then
        L13_1 = math
        L13_1 = L13_1.min
        L14_1 = A1_1
        L15_1 = L12_1
        L13_1 = L13_1(L14_1, L15_1)
        L14_1 = L12_1 - L13_1
        L9_1.availableCount = L14_1
        L14_1 = nil
        L15_1 = A3_1 or L15_1
        if A3_1 then
          L15_1 = L9_1.providerType
          L15_1 = A3_1[L15_1]
        end
        if L15_1 then
          L17_1 = L15_1
          L16_1 = L15_1.MakeSourcingPlan
          L18_1 = A0_1
          L19_1 = L13_1
          L20_1 = L9_1
          L16_1 = L16_1(L17_1, L18_1, L19_1, L20_1)
          L14_1 = L16_1
        else
          L16_1 = _UPVALUE2_
          L17_1 = L16_1
          L16_1 = L16_1.NewIns
          L16_1 = L16_1(L17_1)
          L14_1 = L16_1
          L17_1 = L14_1
          L16_1 = L14_1.Init
          L18_1 = A0_1
          L19_1 = L13_1
          L20_1 = L9_1
          L16_1(L17_1, L18_1, L19_1, L20_1)
        end
        L16_1 = table
        L16_1 = L16_1.insert
        L17_1 = L4_1
        L18_1 = L14_1
        L16_1(L17_1, L18_1)
        A1_1 = A1_1 - L13_1
      end
    end
  end
  L5_1 = L4_1
  L6_1 = A1_1
  return L5_1, L6_1
end

-- Original source =?, lines 312-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPolicyUtil][string:GetBestQuote]
SourcingPolicyUtil.GetBestQuote = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = CollectQuotes
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A3_1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = A2_1 or L5_1
  if not A2_1 then
    L5_1 = DefaultShopQuoteFilter
  end
  L6_1 = FilterQuotes
  L7_1 = L4_1
  L8_1 = L5_1
  L6_1 = L6_1(L7_1, L8_1)
  L4_1 = L6_1
  L6_1 = SortQuotes
  L7_1 = L4_1
  L6_1(L7_1)
  L6_1 = L4_1[1]
  if not L6_1 then
    L6_1 = nil
  end
  L7_1 = L6_1
  L8_1 = L4_1
  return L7_1, L8_1
end

return SourcingPolicyUtil
