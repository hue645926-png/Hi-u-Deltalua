-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.ComparePriceModule
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ComparePriceModule = {}

-- Original source =?, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:Ctor]
ComparePriceModule.Ctor = function(A0_1)
  local L1_1
  L1_1 = {}
  A0_1._sourcingProviders = L1_1
end

-- Original source =?, lines 25-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:OnInitModule]
ComparePriceModule.OnInitModule = function(A0_1)
  local L1_1
end

-- Original source =?, lines 41-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:OnDestroyModule]
ComparePriceModule.OnDestroyModule = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = pairs
  L2_1 = A0_1._sourcingProviders
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = releaseobject
    L7_1 = L5_1
    L6_1(L7_1)
  end
  L1_1 = {}
  A0_1._sourcingProviders = L1_1
end

-- Original source =?, lines 49-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:OnGameFlowChangeLeave]
ComparePriceModule.OnGameFlowChangeLeave = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
  end
end

-- Original source =?, lines 68-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:GetOrCreateItemSourcingProvider]
ComparePriceModule.GetOrCreateItemSourcingProvider = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1._sourcingProviders
  L2_1 = L2_1[A1_1]
  if L2_1 then
    return L2_1
  end
  L3_1 = nil
  L4_1 = Shop
  if A1_1 == L4_1 then
    L4_1 = _UPVALUE1_.require
    L5_1 = "DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingShopProvider"
    L4_1 = L4_1(L5_1)
    L6_1 = L4_1
    L5_1 = L4_1.NewIns
    L5_1 = L5_1(L6_1)
    L3_1 = L5_1
  else
    L4_1 = Auction
    if A1_1 == L4_1 then
      L4_1 = _UPVALUE1_.require
      L5_1 = "DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingAuctionProvider"
      L4_1 = L4_1(L5_1)
      L6_1 = L4_1
      L5_1 = L4_1.NewIns
      L5_1 = L5_1(L6_1)
      L3_1 = L5_1
    else
      L4_1 = Exchange
      if A1_1 == L4_1 then
        L4_1 = _UPVALUE1_.require
        L5_1 = "DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingExchangeProvider"
        L4_1 = L4_1(L5_1)
        L6_1 = L4_1
        L5_1 = L4_1.NewIns
        L5_1 = L5_1(L6_1)
        L3_1 = L5_1
      else
        L4_1 = Inventory
        if A1_1 == L4_1 then
          L4_1 = _UPVALUE1_.require
          L5_1 = "DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingInventoryProvider"
          L4_1 = L4_1(L5_1)
          L6_1 = L4_1
          L5_1 = L4_1.NewIns
          L5_1 = L5_1(L6_1)
          L3_1 = L5_1
        else
          L4_1 = InGamePickup
          if A1_1 == L4_1 then
            L4_1 = _UPVALUE1_.require
            L5_1 = "DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingInGamePickupProvider"
            L4_1 = L4_1(L5_1)
            L6_1 = L4_1
            L5_1 = L4_1.NewIns
            L5_1 = L5_1(L6_1)
            L3_1 = L5_1
          else
            L4_1 = _UPVALUE2_
            L5_1 = "ComparePriceModule:GetOrCreateItemSourcingProvider - unknown providerType: "
            L6_1 = A1_1
            L4_1(L5_1, L6_1)
            L4_1 = nil
            return L4_1
          end
        end
      end
    end
  end
  L4_1 = A0_1._sourcingProviders
  L4_1[A1_1] = L3_1
  return L3_1
end

-- Original source =?, lines 101-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:_BuildDefaultCommonCompletionDemands]
ComparePriceModule.BuildDefaultCommonCompletionDemands = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = {}
  if not A1_1 then
    return L2_1
  end
  L3_1 = ipairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = table
    L8_1 = L8_1.insert
    L9_1 = L2_1
    L10_1 = {}
    L11_1 = L7_1.id
    L10_1.id = L11_1
    L11_1 = L7_1.num
    L10_1.num = L11_1
    L11_1 = L7_1.durabilityLvl
    if not L11_1 then
      L11_1 = L7_1.durabilitylvl
    end
    L10_1.durabilityLvl = L11_1
    L11_1 = L7_1.quoteFilter
    L10_1.quoteFilter = L11_1
    L8_1(L9_1, L10_1)
  end
  return L2_1
end

-- Original source =?, lines 121-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:CreateCommonCompletionSourcingOperation]
ComparePriceModule.CreateCommonCompletionSourcingOperation = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = A1_1 or nil
  if not A1_1 then
    L2_1 = {}
    L3_1 = {}
    L2_1.providerTypes = L3_1
  end
  L3_1 = L2_1.createOperation
  if L3_1 then
    L3_1 = L2_1.createOperation
    L4_1 = A0_1
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      return L3_1
    end
  end
  L3_1 = L2_1.providers
  if not L3_1 then
    L4_1 = L2_1.buildProviders
    if L4_1 then
      L4_1 = L2_1.buildProviders
      L5_1 = A0_1
      L6_1 = L2_1
      L4_1 = L4_1(L5_1, L6_1)
      L3_1 = L4_1
    end
  end
  if not L3_1 then
    L4_1 = {}
    L3_1 = L4_1
    L4_1 = ipairs
    L5_1 = L2_1.providerTypes
    if not L5_1 then
      L5_1 = {}
    end
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L10_1 = A0_1
      L9_1 = A0_1.GetOrCreateItemSourcingProvider
      L11_1 = L8_1
      L9_1 = L9_1(L10_1, L11_1)
      if L9_1 then
        L10_1 = table
        L10_1 = L10_1.insert
        L11_1 = L3_1
        L12_1 = L9_1
        L10_1(L11_1, L12_1)
      end
    end
  end
  L4_1 = A0_1
  L5_1 = {}

  function L6_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L3_2 = _UPVALUE0_.execute
    if L3_2 then
      L3_2 = _UPVALUE0_.execute
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      return L3_2(L4_2, L5_2, L6_2)
    end
    L3_2 = _UPVALUE0_.buildDemands
    if not L3_2 then
      function L3_2(A0_3)
        local L1_3, L2_3, L3_3
        
        L1_3 = _UPVALUE0_
        L2_3 = L1_3
        L1_3 = L1_3._BuildDefaultCommonCompletionDemands
        L3_3 = A0_3
        return L1_3(L2_3, L3_3)
      end
    end
    L4_2 = L3_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = {}
    end
    if A2_2 then
      L5_2 = A2_2.defaultExtraFetchIds
      if L5_2 then
        goto lbl_27
      end
    end
    L5_2 = nil
    ::lbl_27::
    L6_2 = _UPVALUE0_.getExtraFetchIds
    if L6_2 then
      L6_2 = _UPVALUE0_.getExtraFetchIds
      L7_2 = A1_2
      L8_2 = A2_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 ~= nil then
        L5_2 = L6_2
      end
    end
    L6_2 = _UPVALUE2_.ExecuteCompletionSourcing
    L7_2 = L4_2
    L8_2 = _UPVALUE3_
    L9_2 = L5_2
    L10_2 = _UPVALUE0_.policyFn
    return L6_2(L7_2, L8_2, L9_2, L10_2)
  end

  L5_1.Execute = L6_1

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = ipairs
    L2_2 = _UPVALUE1_
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.Reset
      L6_2(L7_2)
    end
  end

  L5_1.Reset = L6_1

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = ipairs
    L2_2 = _UPVALUE1_
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2._providerType
      L7_2 = _UPVALUE2_.ItemAcquisitionType
      L7_2 = L7_2.Auction
      if L6_2 == L7_2 then
        return L5_2
      end
    end
    L1_2 = nil
    return L1_2
  end

  L5_1.GetAuctionProvider = L6_1
  return L5_1
end

-- Original source =?, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:SimpleComparePrice]
ComparePriceModule.SimpleComparePrice = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = SimpleComparePrice
  L4_1 = A1_1
  L5_1 = A2_1
  return L3_1(L4_1, L5_1)
end

-- Original source =?, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:GetCheapBuyItemsCost]
ComparePriceModule.GetCheapBuyItemsCost = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = GetCheapBuyItemsCost
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 220-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:DoCheapBuyBatch]
ComparePriceModule.DoCheapBuyBatch = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1
  L4_1 = New

  function L5_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _UPVALUE0_.DoCheapBuyBatch
    L2_2 = _UPVALUE1_
    L3_2 = _UPVALUE2_
    L4_2 = A0_2
    L1_2(L2_2, L3_2, L4_2)
  end

  L4_1 = L4_1(L5_1)
  L6_1 = L4_1
  L5_1 = L4_1.Then
  L7_1 = A3_1
  L5_1(L6_1, L7_1)
  return L4_1
end

-- Original source =?, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:GenSOLPresetWeaponPropInfo]
ComparePriceModule.GenSOLPresetWeaponPropInfo = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1)
  local L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L8_1 = GenSOLPresetWeaponPropInfo
  L9_1 = A1_1
  L10_1 = A2_1
  L11_1 = A3_1
  L12_1 = A4_1
  L13_1 = A5_1
  L14_1 = A6_1
  L15_1 = A7_1
  return L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
end

-- Original source =?, lines 233-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:GetSocketGUID]
ComparePriceModule.GetSocketGUID = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1
  L4_1 = GetSocketGUID
  L5_1 = A1_1
  L6_1 = A2_1
  L7_1 = A3_1
  return L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:GenerateFinalPreset]
ComparePriceModule.GenerateFinalPreset = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1
  L5_1 = GenerateFinalPreset
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L9_1 = A4_1
  return L5_1(L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 244-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:ShowCheapBuyResultTips]
ComparePriceModule.ShowCheapBuyResultTips = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = ProcessBuyResultTips
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:ShowCommonCompletionPopWindow]
ComparePriceModule.ShowCommonCompletionPopWindow = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.AsyncShowUI
  L4_1 = UIName2ID
  L4_1 = L4_1.CommonCompletionPopWindow
  L5_1 = nil
  L6_1 = nil
  L7_1 = A1_1
  return L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 257-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:ShowShopFluctuationPopWin]
ComparePriceModule.ShowShopFluctuationPopWin = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

  function L4_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = table
    L2_2 = L2_2.nums
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    if L2_2 == 0 then
      L2_2 = Module
      L2_2 = L2_2.CommonTips
      L3_2 = L2_2
      L2_2 = L2_2.ShowSimpleTip
      L4_2 = _UPVALUE1_.Loc
      L4_2 = L4_2.PurchaseFailedBySoldOut
      L2_2(L3_2, L4_2)
      L2_2 = Facade
      L2_2 = L2_2.UIManager
      L3_2 = L2_2
      L2_2 = L2_2.CloseUI
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    else
      L2_2 = _UPVALUE2_
      if L2_2 then
        L2_2 = _UPVALUE2_
        L3_2 = A0_2
        L2_2(L3_2)
      end
    end
  end

  function L5_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
    if not A1_2 then
      return
    end
    L2_2 = #A1_2
    L3_2 = ipairs
    L4_2 = A1_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.id
      L9_2 = _UPVALUE1_.FirstMatch
      L10_2 = A0_2
      
      function L11_2(A0_3)
        local L1_3, L2_3
        L2_3 = A0_3
        L1_3 = A0_3.GetID
        L1_3 = L1_3(L2_3)
        L2_3 = _UPVALUE0_
        L1_3 = L1_3 == L2_3
        return L1_3
      end
      
      L9_2, L10_2 = L9_2(L10_2, L11_2)
      if L10_2 then
        L11_2 = isvalid
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        if L11_2 then
          L12_2 = L10_2
          L11_2 = L10_2.SetSortID
          L13_2 = L2_2 - L6_2
          L11_2(L12_2, L13_2)
        end
      end
    end
    L3_2 = table
    L3_2 = L3_2.sort
    L4_2 = A0_2
    
    function L5_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L3_3 = A0_3
      L2_3 = A0_3.GetSortID
      L2_3 = L2_3(L3_3)
      L4_3 = A1_3
      L3_3 = A1_3.GetSortID
      L3_3 = L3_3(L4_3)
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    
    L3_2(L4_2, L5_2)
  end

  L6_1 = Module
  L6_1 = L6_1.ComparePrice
  L6_1 = L6_1.BuildCommonCompletionPopStyle
  L7_1 = _UPVALUE1_.CommonCompletionSysID
  L7_1 = L7_1.ShopFluctuation
  L8_1 = {}
  L8_1.bDisableConfirmOnClick = true
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = {}
  L7_1.demandItemList = A1_1
  L7_1.fOnConfirm = L4_1
  L7_1.fOnClose = A3_1
  L7_1.fPostProcess = L5_1
  L7_1.style = L6_1
  L8_1 = {}
  L9_1 = {}
  L10_1 = _UPVALUE3_.Shop
  L11_1 = _UPVALUE3_.Auction
  L9_1[1] = L10_1
  L9_1[2] = L11_1
  L8_1.providerTypes = L9_1
  L7_1.sourcingConfig = L8_1
  L8_1 = Facade
  L8_1 = L8_1.UIManager
  L9_1 = L8_1
  L8_1 = L8_1.AsyncShowUI
  L10_1 = UIName2ID
  L10_1 = L10_1.CommonCompletionPopWindow
  L11_1 = nil
  L12_1 = nil
  L13_1 = L7_1
  return L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
end

-- Original source =?, lines 312-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:ShowGunsmithFluctuationPopWin]
ComparePriceModule.ShowGunsmithFluctuationPopWin = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L4_1 = {}
  L4_1.weaponDescription = A1_1
  L4_1.bShopWhenPurchaseSuccess = A2_1
  L4_1.sys_ID = A3_1
  L5_1 = Facade
  L5_1 = L5_1.UIManager
  L6_1 = L5_1
  L5_1 = L5_1.AsyncShowUI
  L7_1 = UIName2ID
  L7_1 = L7_1.GunsmithCompletionPopWindow
  L8_1 = nil
  L9_1 = nil
  L10_1 = L4_1
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 329-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:ShowBlackSiteFluctuationPopWin]
ComparePriceModule.ShowBlackSiteFluctuationPopWin = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L5_1 = A2_1 or nil
  if not A2_1 then
    L5_1 = CSCheapBuyScene
    L5_1 = L5_1.CheapBuyScene_Safehouse
  end
  L6_1 = A4_1 or L6_1
  if not A4_1 then
    L6_1 = _UPVALUE1_.CommonCompletionSysID
    L6_1 = L6_1.BlackSite
  end
  L7_1 = {}
  if A3_1 then
    L7_1 = A3_1
  else
    L8_1 = pairs
    L9_1 = A1_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = table
      L13_1 = L13_1.insert
      L14_1 = L7_1
      L15_1 = {}
      L15_1.id = L11_1
      L15_1.num = L12_1
      L16_1 = ESlotType
      L16_1 = L16_1.None
      L15_1.targetSlotType = L16_1
      L13_1(L14_1, L15_1)
    end
  end

  function L8_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
    L2_2 = Module
    L2_2 = L2_2.BlackSite
    L3_2 = L2_2
    L2_2 = L2_2.CheckFormulaCollectBtnCDFinish
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      return
    end
    L2_2 = Server
    L2_2 = L2_2.InventoryServer
    L3_2 = L2_2
    L2_2 = L2_2.GetPlayerCurrencyNum
    L4_2 = ECurrencyClientType
    L4_2 = L4_2.OnlyUnBind
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = A1_2
    L3_2 = A1_2._GetTotalPrice
    L3_2, L4_2 = L3_2(L4_2)
    L5_2 = false
    L6_2 = 1
    L7_2 = A1_2._itemUIdataContainer
    L7_2 = #L7_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = A1_2._itemUIdataContainer
      L10_2 = L10_2[L9_2]
      L12_2 = L10_2
      L11_2 = L10_2.GetSelect
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L12_2 = L10_2
        L11_2 = L10_2.GetExchangeID
        L11_2 = L11_2(L12_2)
        if L11_2 then
          L5_2 = true
          break
        end
      end
    end
    if L4_2 == 0 and not L5_2 then
      L6_2 = Module
      L6_2 = L6_2.CommonTips
      L7_2 = L6_2
      L6_2 = L6_2.ShowSimpleTip
      L8_2 = _UPVALUE1_.Loc
      L8_2 = L8_2.PurchaseFailedBySoldOut
      L6_2(L7_2, L8_2)
    elseif L2_2 < L4_2 then
      L6_2 = Module
      L6_2 = L6_2.CommonTips
      L7_2 = L6_2
      L6_2 = L6_2.ShowSimpleTip
      L8_2 = Module
      L8_2 = L8_2.BlackSite
      L8_2 = L8_2.Config
      L8_2 = L8_2.Loc
      L8_2 = L8_2.BlackSiteMoneyNotMet
      L6_2(L7_2, L8_2)
    else
      L6_2 = A1_2._itemUIdataContainer
      L7_2 = #L6_2
      L8_2 = {}
      L9_2 = {}
      L10_2 = 1
      L11_2 = L7_2
      L12_2 = 1
      for L13_2 = L10_2, L11_2, L12_2 do
        L14_2 = L6_2[L13_2]
        L16_2 = L14_2
        L15_2 = L14_2.GetSaleChannelType
        L15_2 = L15_2(L16_2)
        L16_2 = _UPVALUE1_.ItemAcquisitionType
        L16_2 = L16_2.Auction
        if L15_2 ~= L16_2 then
          L16_2 = L14_2
          L15_2 = L14_2.GetSaleChannelType
          L15_2 = L15_2(L16_2)
          L16_2 = _UPVALUE1_.ItemAcquisitionType
          L16_2 = L16_2.Shop
          if L15_2 ~= L16_2 then
            goto lbl_94
          end
        end
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L8_2
        L17_2 = {}
        L19_2 = L14_2
        L18_2 = L14_2.GetID
        L18_2 = L18_2(L19_2)
        L17_2.id = L18_2
        L19_2 = L14_2
        L18_2 = L14_2.GetNum
        L18_2 = L18_2(L19_2)
        L17_2.num = L18_2
        L18_2 = ESlotType
        L18_2 = L18_2.None
        L17_2.targetSlotType = L18_2
        L15_2(L16_2, L17_2)
        goto lbl_131
        ::lbl_94::
        L16_2 = L14_2
        L15_2 = L14_2.GetExchangeID
        L15_2 = L15_2(L16_2)
        if L15_2 then
          L15_2 = pairs
          L17_2 = L14_2
          L16_2 = L14_2.GetExchangeBuyList
          L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L16_2(L17_2)
          L15_2, L16_2, L17_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
          for L18_2, L19_2 in L15_2, L16_2, L17_2 do
            L20_2 = L19_2.num
            if 0 < L20_2 then
              L20_2 = table
              L20_2 = L20_2.insert
              L21_2 = L8_2
              L22_2 = {}
              L23_2 = L19_2.id
              L22_2.id = L23_2
              L23_2 = L19_2.num
              L22_2.num = L23_2
              L23_2 = ESlotType
              L23_2 = L23_2.None
              L22_2.targetSlotType = L23_2
              L20_2(L21_2, L22_2)
            end
          end
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L9_2
          L17_2 = {}
          L19_2 = L14_2
          L18_2 = L14_2.GetExchangeID
          L18_2 = L18_2(L19_2)
          L17_2.id = L18_2
          L19_2 = L14_2
          L18_2 = L14_2.GetExchangeCount
          L18_2 = L18_2(L19_2)
          L17_2.num = L18_2
          L15_2(L16_2, L17_2)
        end
        ::lbl_131::
      end
      L10_2 = {}
      L11_2 = ipairs
      L12_2 = L8_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = false
        L17_2 = ipairs
        L18_2 = L10_2
        L17_2, L18_2, L19_2 = L17_2(L18_2)
        for L20_2, L21_2 in L17_2, L18_2, L19_2 do
          L22_2 = L21_2.id
          L23_2 = L15_2.id
          if L22_2 == L23_2 then
            L22_2 = L21_2.num
            L23_2 = L15_2.num
            L22_2 = L22_2 + L23_2
            L21_2.num = L22_2
            L16_2 = true
            break
          end
        end
        if not L16_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L10_2
          L19_2 = {}
          L20_2 = L15_2.id
          L19_2.id = L20_2
          L20_2 = L15_2.num
          L19_2.num = L20_2
          L20_2 = ESlotType
          L20_2 = L20_2.None
          L19_2.targetSlotType = L20_2
          L17_2(L18_2, L19_2)
        end
      end
      L11_2 = _UPVALUE2_.NewResolved
      L11_2 = L11_2()
      L13_2 = A1_2
      L12_2 = A1_2.SetConfirmBtnEnable
      L14_2 = false
      L12_2(L13_2, L14_2)
      L13_2 = L11_2
      L12_2 = L11_2.Then
      
      function L14_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = _UPVALUE0_
        L0_3 = #L0_3
        if 0 < L0_3 then
          L0_3 = Module
          L0_3 = L0_3.ComparePrice
          L1_3 = L0_3
          L0_3 = L0_3.DoCheapBuyBatch
          L2_3 = _UPVALUE0_
          L3_3 = _UPVALUE2_
          return L0_3(L1_3, L2_3, L3_3)
        end
      end
      
      L12_2 = L12_2(L13_2, L14_2)
      L11_2 = L12_2
      L13_2 = L11_2
      L12_2 = L11_2.Then
      
      function L14_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
        L0_3 = {}
        L1_3 = ipairs
        L2_3 = _UPVALUE1_
        L1_3, L2_3, L3_3 = L1_3(L2_3)
        for L4_3, L5_3 in L1_3, L2_3, L3_3 do
          L6_3 = Server
          L6_3 = L6_3.ShopServer
          L7_3 = L6_3
          L6_3 = L6_3.GetShopItemByExchangeId
          L8_3 = L5_3.id
          L6_3 = L6_3(L7_3, L8_3)
          L7_3 = table
          L7_3 = L7_3.insert
          L8_3 = L0_3
          L9_3 = Module
          L9_3 = L9_3.Shop
          L10_3 = L9_3
          L9_3 = L9_3.DoShopPropWithPromise
          L11_3 = L6_3
          L12_3 = L5_3.num
          L13_3 = nil
          L14_3 = nil
          L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L9_3(L10_3, L11_3, L12_3, L13_3, L14_3)
          L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
        end
        L1_3 = _UPVALUE2_.Combine
        L2_3 = L0_3
        L3_3 = "all"
        L4_3 = true
        return L1_3(L2_3, L3_3, L4_3)
      end
      
      L12_2 = L12_2(L13_2, L14_2)
      L11_2 = L12_2
      L13_2 = L11_2
      L12_2 = L11_2.Always
      L14_2 = CreateCallBack
      
      function L15_2()
        local L0_3, L1_3, L2_3
        L0_3 = Facade
        L0_3 = L0_3.UIManager
        L1_3 = L0_3
        L0_3 = L0_3.CloseUI
        L2_3 = _UPVALUE1_
        L0_3(L1_3, L2_3)
      end
      
      L16_2 = A1_2
      L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L14_2(L15_2, L16_2)
      L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    end
    L6_2 = Module
    L6_2 = L6_2.ItemDetail
    L7_2 = L6_2
    L6_2 = L6_2.CloseAllPopUI
    L6_2(L7_2)
  end

  L9_1 = {}
  L9_1.demandItemList = L7_1
  L9_1.fOnConfirm = L8_1
  L10_1 = Module
  L10_1 = L10_1.ComparePrice
  L10_1 = L10_1.BuildCommonCompletionPopStyle
  L11_1 = L6_1
  L12_1 = {}
  L12_1.cheapBuyScene = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.style = L10_1
  L10_1 = {}
  L11_1 = {}
  L12_1 = _UPVALUE3_.Shop
  L13_1 = _UPVALUE3_.Auction
  L14_1 = _UPVALUE3_.Exchange
  L11_1[1] = L12_1
  L11_1[2] = L13_1
  L11_1[3] = L14_1
  L10_1.providerTypes = L11_1
  L9_1.sourcingConfig = L10_1
  L10_1 = Facade
  L10_1 = L10_1.UIManager
  L11_1 = L10_1
  L10_1 = L10_1.AsyncShowUI
  L12_1 = UIName2ID
  L12_1 = L12_1.CommonCompletionPopWindow
  L13_1 = nil
  L14_1 = nil
  L15_1 = L9_1
  L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
end

-- Original source =?, lines 449-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:ShowAssmblyPlanConfirmPopWin]
ComparePriceModule.ShowAssmblyPlanConfirmPopWin = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L4_1 = {}
  L5_1 = ipairs
  L6_1 = A1_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1.id
    L11_1 = L4_1[L10_1]
    if not L11_1 then
      L11_1 = {}
      L12_1 = L9_1.id
      L11_1.id = L12_1
      L11_1.num = 0
      L12_1 = ESlotType
      L12_1 = L12_1.None
      L11_1.targetSlotType = L12_1
      L4_1[L10_1] = L11_1
    end
    L11_1 = L4_1[L10_1]
    L12_1 = L4_1[L10_1]
    L12_1 = L12_1.num
    L13_1 = L9_1.num
    L12_1 = L12_1 + L13_1
    L11_1.num = L12_1
  end
  L5_1 = {}
  L6_1 = pairs
  L7_1 = L4_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = table
    L11_1 = L11_1.insert
    L12_1 = L5_1
    L13_1 = L10_1
    L11_1(L12_1, L13_1)
  end

  function L6_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    if A1_2 then
      L2_2 = Facade
      L2_2 = L2_2.UIManager
      L3_2 = L2_2
      L2_2 = L2_2.CloseUI
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end

  L7_1 = {}
  L7_1.demandItemList = L5_1
  L7_1.fOnConfirm = L6_1
  L7_1.fOnClose = A2_1
  L8_1 = Module
  L8_1 = L8_1.ComparePrice
  L8_1 = L8_1.BuildCommonCompletionPopStyle
  L9_1 = A3_1 or L9_1
  if not A3_1 then
    L9_1 = _UPVALUE1_.CommonCompletionSysID
    L9_1 = L9_1.AssemblyPlan
  end
  L10_1 = {}
  L10_1.bShowOwnerItems = true
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.style = L8_1
  L8_1 = {}
  L9_1 = {}
  L10_1 = _UPVALUE2_.Shop
  L11_1 = _UPVALUE2_.Auction
  L12_1 = _UPVALUE2_.Inventory
  L9_1[1] = L10_1
  L9_1[2] = L11_1
  L9_1[3] = L12_1
  L8_1.providerTypes = L9_1
  L7_1.sourcingConfig = L8_1
  L8_1 = Facade
  L8_1 = L8_1.UIManager
  L9_1 = L8_1
  L8_1 = L8_1.AsyncShowUI
  L10_1 = UIName2ID
  L10_1 = L10_1.CommonCompletionPopWindow
  L11_1 = nil
  L12_1 = nil
  L13_1 = L7_1
  L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
end

-- Original source =?, lines 511-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceModule][string:BuildCommonCompletionPopStyle]
ComparePriceModule.BuildCommonCompletionPopStyle = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = {}
  L3_1 = Module
  L3_1 = L3_1.BlackSite
  L3_1 = L3_1.Config
  L3_1 = L3_1.Loc
  L3_1 = L3_1.BlackSiteCompleteWithOneClick
  L2_1.title = L3_1
  L3_1 = _UPVALUE1_.CategorizeType
  L3_1 = L3_1.None
  L2_1.categorizeType = L3_1
  L3_1 = _UPVALUE1_.SelectionType
  L3_1 = L3_1.None
  L2_1.selectionType = L3_1
  L2_1.bShowOwnerItems = false
  L2_1.bPriceComparisonAlert = false
  L2_1.cheapBuyScene = nil
  L2_1.windowLayoutType = 0
  L2_1.bDisableConfirmOnClick = false
  L2_1.auctionPanelItemId = nil
  if A0_1 then
    L3_1 = Facade
    L3_1 = L3_1.TableManager
    L4_1 = L3_1
    L3_1 = L3_1.GetRowByKey
    L5_1 = "CommonCompletionConfig"
    L6_1 = tostring
    L7_1 = A0_1
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
    if L3_1 then
      L4_1 = L3_1.CommonCompletionSystemTitle
      L2_1.title = L4_1
      L4_1 = L3_1.CategoryType
      L2_1.categorizeType = L4_1
      L4_1 = L3_1.CheckboxType
      L2_1.selectionType = L4_1
      L4_1 = L3_1.ShowOwnerItems
      L4_1 = L4_1 == 1
      L2_1.bShowOwnerItems = L4_1
      L4_1 = L3_1.PriceComparisonAlert
      L4_1 = L4_1 == 1
      L2_1.bPriceComparisonAlert = L4_1
    end
  end
  if A1_1 then
    L3_1 = pairs
    L4_1 = A1_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L2_1[L6_1] = L7_1
    end
  end
  return L2_1
end

return ComparePriceModule
