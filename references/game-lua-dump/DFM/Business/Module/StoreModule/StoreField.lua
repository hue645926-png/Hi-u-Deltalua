-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.StoreModule.StoreField
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoreField = {}

-- Original source =?, lines 13-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:Ctor]
StoreField.Ctor = function(A0_1)
  local L1_1, L2_1
  L1_1 = {}
  A0_1._storeTabInfo = L1_1
  A0_1._jumpMainTabId = nil
  A0_1._jumpSubTabId = nil
  A0_1._jumpItemId = nil
  A0_1._selectMainTabId = nil
  A0_1._selectSubTabId = nil
  A0_1._selectStoreItemId = nil
  A0_1._selectStoreItem = nil
  A0_1._bIsOpeningBox = false
  A0_1._canPlay = true
  A0_1._canLNPlay = true
  A0_1._canMandelStopAudio = true
  L1_1 = {}
  A0_1._hasTabVedioPlayed = L1_1
  L1_1 = {}
  A0_1._mandelDrawItemList = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.InitHeroTypeInfo
  L1_1(L2_1)
  L1_1 = {}
  A0_1.lotteryPoolInfoArray = L1_1
  L1_1 = {}
  A0_1.lotteryPoolInfoMap = L1_1
  L1_1 = {}
  A0_1._mandelDrawItemList = L1_1
  A0_1._curMusicName = ""
  A0_1._curMandelMusicName = ""
  A0_1._toPricePool = false
  A0_1._bAlphaCardOpenSubUI = false
  A0_1._lotteryTabNum = nil
  L2_1 = A0_1
  L1_1 = A0_1.InitSafeBoxInfo
  L1_1(L2_1)
end

-- Original source =?, lines 51-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetIsStoreVar]
StoreField.SetIsStoreVar = function(A0_1, A1_1)
end

-- Original source =?, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetIsStoreVar]
StoreField.GetIsStoreVar = function(A0_1)
  local L1_1
end

-- Original source =?, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetMainPanel]
StoreField.SetMainPanel = function(A0_1, A1_1)
  A0_1._mainPanel = A1_1
end

-- Original source =?, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetMainPanel]
StoreField.GetMainPanel = function(A0_1)
  local L1_1
  L1_1 = A0_1._mainPanel
  return L1_1
end

-- Original source =?, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetAlphaCardOpenSubUI]
StoreField.SetAlphaCardOpenSubUI = function(A0_1, A1_1)
  A0_1._bAlphaCardOpenSubUI = A1_1
end

-- Original source =?, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:IsAlphaCardOpenSubUI]
StoreField.IsAlphaCardOpenSubUI = function(A0_1)
  local L1_1
  L1_1 = A0_1._bAlphaCardOpenSubUI
  L1_1 = L1_1 == true
  return L1_1
end

-- Original source =?, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:OnClearField]
StoreField.OnClearField = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.SetCurMusicName
  L3_1 = nil
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 96-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GenTabInfo]
StoreField.GenTabInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = {}
  A0_1._storeTabInfo = L1_1
  L1_1 = Module
  L1_1 = L1_1.Store
  L1_1 = L1_1.Config
  L1_1 = L1_1.StoreTabConfig
  L2_1 = pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.bHide
    if not L7_1 then
      L7_1 = declare_if_nil
      L8_1 = A0_1._storeTabInfo
      L9_1 = L6_1.MainTabId
      L10_1 = {}
      L11_1 = L6_1.MainTabId
      L10_1.mainTabId = L11_1
      L11_1 = L6_1.MainTabName
      L10_1.mainTabName = L11_1
      L11_1 = {}
      L10_1.subTabList = L11_1
      L7_1(L8_1, L9_1, L10_1)
      L7_1 = L6_1.SubTabId
      if 0 < L7_1 then
        L7_1 = declare_if_nil
        L8_1 = A0_1._storeTabInfo
        L9_1 = L6_1.MainTabId
        L8_1 = L8_1[L9_1]
        L8_1 = L8_1.subTabList
        L9_1 = L6_1.SubTabId
        L10_1 = {}
        L11_1 = L6_1.SubTabId
        L10_1.subTabId = L11_1
        L11_1 = L6_1.SubTabName
        L10_1.subTabName = L11_1
        L11_1 = L6_1.SubTabOrder
        L10_1.subTabOrder = L11_1
        L7_1(L8_1, L9_1, L10_1)
      end
    end
  end

  function L2_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.mainTabId
    L3_2 = A1_2.mainTabId
    L2_2 = L2_2 < L3_2
    return L2_2
  end

  L3_1 = table
  L3_1 = L3_1.tolist
  L4_1 = A0_1._storeTabInfo
  L3_1 = L3_1(L4_1)
  A0_1._storeTabInfo = L3_1
  L3_1 = table
  L3_1 = L3_1.sort
  L4_1 = A0_1._storeTabInfo
  L5_1 = L2_1
  L3_1(L4_1, L5_1)

  function L3_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.subTabOrder
    L3_2 = A1_2.subTabOrder
    L2_2 = L2_2 < L3_2
    return L2_2
  end

  L4_1 = pairs
  L5_1 = A0_1._storeTabInfo
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = table
    L9_1 = L9_1.tolist
    L10_1 = L8_1.subTabList
    L9_1 = L9_1(L10_1)
    L8_1.subTabList = L9_1
    L9_1 = table
    L9_1 = L9_1.sort
    L10_1 = L8_1.subTabList
    L11_1 = L3_1
    L9_1(L10_1, L11_1)
  end
end

-- Original source =?, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetTabInfo]
StoreField.GetTabInfo = function(A0_1)
  local L1_1
  L1_1 = A0_1._storeTabInfo
  return L1_1
end

-- Original source =?, lines 138-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:IsTabHide]
StoreField.IsTabHide = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = Module
  L3_1 = L3_1.Store
  L3_1 = L3_1.Config
  L3_1 = L3_1.StoreTabConfig
  L4_1 = pairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.MainTabId
    if L9_1 == A1_1 then
      L9_1 = L8_1.SubTabId
      if L9_1 == A2_1 then
        L9_1 = L8_1.bHide
        return L9_1
      end
    end
  end
  L4_1 = false
  return L4_1
end

-- Original source =?, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetJumpMainTabId]
StoreField.SetJumpMainTabId = function(A0_1, A1_1)
  A0_1._jumpMainTabId = A1_1
end

-- Original source =?, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetJumpMainTabId]
StoreField.GetJumpMainTabId = function(A0_1)
  local L1_1
  L1_1 = A0_1._jumpMainTabId
  return L1_1
end

-- Original source =?, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetJumpSubTabId]
StoreField.SetJumpSubTabId = function(A0_1, A1_1)
  A0_1._jumpSubTabId = A1_1
end

-- Original source =?, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetJumpSubTabId]
StoreField.GetJumpSubTabId = function(A0_1)
  local L1_1
  L1_1 = A0_1._jumpSubTabId
  return L1_1
end

-- Original source =?, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetJumpStoreItemId]
StoreField.SetJumpStoreItemId = function(A0_1, A1_1)
  A0_1._jumpStoreItemId = A1_1
end

-- Original source =?, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetJumpStoreItemId]
StoreField.GetJumpStoreItemId = function(A0_1)
  local L1_1
  L1_1 = A0_1._jumpStoreItemId
  return L1_1
end

-- Original source =?, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetNowTabID]
StoreField.SetNowTabID = function(A0_1, A1_1)
  A0_1._nowTabID = A1_1
end

-- Original source =?, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetNowTabID]
StoreField.GetNowTabID = function(A0_1)
  local L1_1
  L1_1 = A0_1._nowTabID
  return L1_1
end

-- Original source =?, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetSelectMainTabId]
StoreField.SetSelectMainTabId = function(A0_1, A1_1)
  A0_1._selectMainTabId = A1_1
end

-- Original source =?, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetSelectMainTabId]
StoreField.GetSelectMainTabId = function(A0_1)
  local L1_1
  L1_1 = A0_1._selectMainTabId
  return L1_1
end

-- Original source =?, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetSelectSubTabId]
StoreField.SetSelectSubTabId = function(A0_1, A1_1)
  A0_1._selectSubTabId = A1_1
end

-- Original source =?, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetSelectSubTabId]
StoreField.GetSelectSubTabId = function(A0_1)
  local L1_1
  L1_1 = A0_1._selectSubTabId
  return L1_1
end

-- Original source =?, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetSelectStoreItemId]
StoreField.SetSelectStoreItemId = function(A0_1, A1_1)
  A0_1._selectStoreItemId = A1_1
end

-- Original source =?, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetSelectStoreItemId]
StoreField.GetSelectStoreItemId = function(A0_1)
  local L1_1
  L1_1 = A0_1._selectStoreItemId
  return L1_1
end

-- Original source =?, lines 212-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetSelectStoreItem]
StoreField.SetSelectStoreItem = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  A0_1._selectStoreItem = A1_1
  if A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.SetSelectStoreItemId
    L4_1 = A1_1.storeItemId
    L2_1(L3_1, L4_1)
  else
    L3_1 = A0_1
    L2_1 = A0_1.SetSelectStoreItemId
    L4_1 = nil
    L2_1(L3_1, L4_1)
  end
  L2_1 = Module
  L2_1 = L2_1.Store
  L2_1 = L2_1.Config
  L2_1 = L2_1.evtSelectItemChange
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetSelectStoreItem]
StoreField.GetSelectStoreItem = function(A0_1)
  local L1_1
  L1_1 = A0_1._selectStoreItem
  return L1_1
end

-- Original source =?, lines 234-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetStoreItemList]
StoreField.GetStoreItemList = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L4_1 = setdefault
  L5_1 = A3_1
  L6_1 = false
  L4_1 = L4_1(L5_1, L6_1)
  A3_1 = L4_1
  L4_1 = Server
  L4_1 = L4_1.StoreServer
  L5_1 = L4_1
  L4_1 = L4_1.GetStoreItemList
  L4_1 = L4_1(L5_1)
  L5_1 = {}
  if L4_1 == nil then
    L6_1 = _UPVALUE1_
    L7_1 = "[StoreField] GetStoreItemList allItemList is nil"
    L6_1(L7_1)
    return L5_1
  end
  L6_1 = TimeUtil
  L6_1 = L6_1.GetCurrentTime
  L6_1 = L6_1()
  if A2_1 == 0 then
    L7_1 = pairs
    L8_1 = L4_1
    L7_1, L8_1, L9_1 = L7_1(L8_1)
    for L10_1, L11_1 in L7_1, L8_1, L9_1 do
      L12_1 = L11_1.mainTabId
      if L12_1 == A1_1 then
        L12_1 = L11_1.begin_time
        if L6_1 >= L12_1 then
          L12_1 = L11_1.end_time
          if L6_1 < L12_1 then
            L12_1 = L11_1.mainTabId
            L13_1 = EStoreMainTab
            L13_1 = L13_1.Gun
            if L12_1 == L13_1 then
              L12_1 = L11_1.subTabId
              L13_1 = EStoreSpecialSubTab
              L13_1 = L13_1.GunTheme
              if L12_1 == L13_1 then
            end
            else
              L12_1 = L11_1.mainTabId
              L13_1 = EStoreMainTab
              L13_1 = L13_1.Hero
              if L12_1 == L13_1 then
                L12_1 = Server
                L12_1 = L12_1.HeroServer
                L13_1 = L12_1
                L12_1 = L12_1.IsHeroUserSelectable
                L14_1 = L11_1.itemId
                L12_1 = L12_1(L13_1, L14_1)
                if not L12_1 then
              end
              else
                L13_1 = A0_1
                L12_1 = A0_1.IsTabHide
                L14_1 = A1_1
                L15_1 = L11_1.subTabId
                L12_1 = L12_1(L13_1, L14_1, L15_1)
                if not L12_1 then
                  if A3_1 then
                    L13_1 = L11_1
                    L12_1 = L11_1.IsOwn
                    L12_1 = L12_1(L13_1)
                    if not L12_1 then
                      L12_1 = table
                      L12_1 = L12_1.insert
                      L13_1 = L5_1
                      L14_1 = L11_1
                      L12_1(L13_1, L14_1)
                    end
                  else
                    L12_1 = table
                    L12_1 = L12_1.insert
                    L13_1 = L5_1
                    L14_1 = L11_1
                    L12_1(L13_1, L14_1)
                  end
                end
              end
            end
          end
        end
      end
    end
  else
    L7_1 = pairs
    L8_1 = L4_1
    L7_1, L8_1, L9_1 = L7_1(L8_1)
    for L10_1, L11_1 in L7_1, L8_1, L9_1 do
      L12_1 = L11_1.mainTabId
      if L12_1 == A1_1 then
        L12_1 = L11_1.subTabId
        if L12_1 == A2_1 then
          L12_1 = L11_1.begin_time
          if L6_1 >= L12_1 then
            L12_1 = L11_1.end_time
            if L6_1 < L12_1 then
              if A3_1 then
                L13_1 = L11_1
                L12_1 = L11_1.IsOwn
                L12_1 = L12_1(L13_1)
                if not L12_1 then
                  L12_1 = table
                  L12_1 = L12_1.insert
                  L13_1 = L5_1
                  L14_1 = L11_1
                  L12_1(L13_1, L14_1)
                end
              else
                L12_1 = table
                L12_1 = L12_1.insert
                L13_1 = L5_1
                L14_1 = L11_1
                L12_1(L13_1, L14_1)
              end
            end
          end
        end
      end
    end
  end
  return L5_1
end

-- Original source =?, lines 282-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetSortFunction]
StoreField.GetSortFunction = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1
  L3_1 = nil
  if A2_1 then
    L4_1 = EStoreSortType
    L4_1 = L4_1.Default
    if A1_1 == L4_1 then
      function L4_1(A0_2, A1_2)
        local L2_2, L3_2
        
        L2_2 = A0_2.discount
        L3_2 = A1_2.discount
        if L2_2 ~= L3_2 then
          L2_2 = A0_2.discount
          L3_2 = A1_2.discount
          L2_2 = L2_2 < L3_2
          return L2_2
        end
        L2_2 = A0_2.begin_time
        L3_2 = A1_2.begin_time
        if L2_2 ~= L3_2 then
          L2_2 = A0_2.begin_time
          L3_2 = A1_2.begin_time
          L2_2 = L2_2 < L3_2
          return L2_2
        end
        L2_2 = A0_2.nameSort
        L3_2 = A1_2.nameSort
        if L2_2 ~= L3_2 then
          L2_2 = A0_2.nameSort
          L3_2 = A1_2.nameSort
          L2_2 = L2_2 < L3_2
          return L2_2
        end
        L2_2 = A0_2.name
        L3_2 = A1_2.name
        if L2_2 ~= L3_2 then
          L2_2 = A0_2.name
          L3_2 = A1_2.name
          L2_2 = L2_2 < L3_2
          return L2_2
        end
        L2_2 = false
        return L2_2
      end
      
      L3_1 = L4_1
    else
      L4_1 = EStoreSortType
      L4_1 = L4_1.Time
      if A1_1 == L4_1 then
        function L4_1(A0_2, A1_2)
          local L2_2, L3_2
          
          L2_2 = A0_2.begin_time
          L3_2 = A1_2.begin_time
          L2_2 = L2_2 < L3_2
          return L2_2
        end
        
        L3_1 = L4_1
      else
        L4_1 = EStoreSortType
        L4_1 = L4_1.Alphabet
        if A1_1 == L4_1 then
          function L4_1(A0_2, A1_2)
            local L2_2, L3_2
            
            L2_2 = A0_2.nameSort
            L3_2 = A1_2.nameSort
            if L2_2 == L3_2 then
              L2_2 = A0_2.name
              L3_2 = A1_2.name
              L2_2 = L2_2 < L3_2
              return L2_2
            end
            L2_2 = A0_2.nameSort
            L3_2 = A1_2.nameSort
            L2_2 = L2_2 < L3_2
            return L2_2
          end
          
          L3_1 = L4_1
        else
          L4_1 = EStoreSortType
          L4_1 = L4_1.Price
          if A1_1 == L4_1 then
            function L4_1(A0_2, A1_2)
              local L2_2, L3_2, L4_2
              
              L3_2 = A0_2
              L2_2 = A0_2.GetPrice
              L2_2 = L2_2(L3_2)
              if not L2_2 then
                L2_2 = 0
              end
              L4_2 = A1_2
              L3_2 = A1_2.GetPrice
              L3_2 = L3_2(L4_2)
              if not L3_2 then
                L3_2 = 0
              end
              L4_2 = L2_2 < L3_2
              return L4_2
            end
            
            L3_1 = L4_1
          end
        end
      end
    end
  else
    L4_1 = EStoreSortType
    L4_1 = L4_1.Default
    if A1_1 == L4_1 then
      function L4_1(A0_2, A1_2)
        local L2_2, L3_2
        
        L2_2 = A0_2.discount
        L3_2 = A1_2.discount
        if L2_2 ~= L3_2 then
          L2_2 = A0_2.discount
          L3_2 = A1_2.discount
          L2_2 = L2_2 > L3_2
          return L2_2
        end
        L2_2 = A0_2.begin_time
        L3_2 = A1_2.begin_time
        if L2_2 ~= L3_2 then
          L2_2 = A0_2.begin_time
          L3_2 = A1_2.begin_time
          L2_2 = L2_2 > L3_2
          return L2_2
        end
        L2_2 = A0_2.nameSort
        L3_2 = A1_2.nameSort
        if L2_2 ~= L3_2 then
          L2_2 = A0_2.nameSort
          L3_2 = A1_2.nameSort
          L2_2 = L2_2 > L3_2
          return L2_2
        end
        L2_2 = A0_2.name
        L3_2 = A1_2.name
        if L2_2 ~= L3_2 then
          L2_2 = A0_2.name
          L3_2 = A1_2.name
          L2_2 = L2_2 > L3_2
          return L2_2
        end
        L2_2 = false
        return L2_2
      end
      
      L3_1 = L4_1
    else
      L4_1 = EStoreSortType
      L4_1 = L4_1.Time
      if A1_1 == L4_1 then
        function L4_1(A0_2, A1_2)
          local L2_2, L3_2
          
          L2_2 = A0_2.begin_time
          L3_2 = A1_2.begin_time
          L2_2 = L2_2 > L3_2
          return L2_2
        end
        
        L3_1 = L4_1
      else
        L4_1 = EStoreSortType
        L4_1 = L4_1.Alphabet
        if A1_1 == L4_1 then
          function L4_1(A0_2, A1_2)
            local L2_2, L3_2
            
            L2_2 = A0_2.nameSort
            L3_2 = A1_2.nameSort
            if L2_2 == L3_2 then
              L2_2 = A0_2.name
              L3_2 = A1_2.name
              L2_2 = L2_2 > L3_2
              return L2_2
            end
            L2_2 = A0_2.nameSort
            L3_2 = A1_2.nameSort
            L2_2 = L2_2 > L3_2
            return L2_2
          end
          
          L3_1 = L4_1
        else
          L4_1 = EStoreSortType
          L4_1 = L4_1.Price
          if A1_1 == L4_1 then
            function L4_1(A0_2, A1_2)
              local L2_2, L3_2, L4_2
              
              L3_2 = A0_2
              L2_2 = A0_2.GetPrice
              L2_2 = L2_2(L3_2)
              if not L2_2 then
                L2_2 = 0
              end
              L4_2 = A1_2
              L3_2 = A1_2.GetPrice
              L3_2 = L3_2(L4_2)
              if not L3_2 then
                L3_2 = 0
              end
              L4_2 = L2_2 > L3_2
              return L4_2
            end
            
            L3_1 = L4_1
          end
        end
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 362-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:InitHeroTypeInfo]
StoreField.InitHeroTypeInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = {}
  A0_1._heroTypeInfoList = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "ArmedForceData"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = {}
    L8_1 = L6_1.ArmedForceId
    if not L8_1 then
      L8_1 = 0
    end
    L7_1.id = L8_1
    L8_1 = L6_1.Name
    if not L8_1 then
      L8_1 = ""
    end
    L7_1.name = L8_1
    L8_1 = table
    L8_1 = L8_1.insert
    L9_1 = A0_1._heroTypeInfoList
    L10_1 = L7_1
    L8_1(L9_1, L10_1)
  end
  L2_1 = table
  L2_1 = L2_1.sort
  L3_1 = A0_1._heroTypeInfoList

  function L4_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.id
    L3_2 = A1_2.id
    L2_2 = L2_2 < L3_2
    return L2_2
  end

  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 378-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetHeroTypeInfo]
StoreField.GetHeroTypeInfo = function(A0_1)
  local L1_1
  L1_1 = A0_1._heroTypeInfoList
  return L1_1
end

-- Original source =?, lines 383-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetWeaponTypeInfo]
StoreField.GetWeaponTypeInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = {}
  if A1_1 == nil then
    return L2_1
  end
  L3_1 = {}
  L4_1 = ipairs
  L5_1 = A1_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.baseItemId
    if L9_1 ~= 0 then
      L9_1 = L8_1.baseItemId
      L9_1 = L3_1[L9_1]
      if L9_1 then
      else
        L9_1 = ""
        L10_1 = _UPVALUE1_.GetItemConfigById
        L11_1 = L8_1.baseItemId
        L10_1 = L10_1(L11_1)
        if L10_1 then
          L11_1 = tostring
          L12_1 = L10_1.Name
          L11_1 = L11_1(L12_1)
          L9_1 = L11_1
        end
        L11_1 = {}
        L12_1 = L8_1.baseItemId
        L11_1.id = L12_1
        L11_1.name = L9_1
        L12_1 = L8_1.baseItemId
        L3_1[L12_1] = L11_1
      end
    end
  end
  L4_1 = table
  L4_1 = L4_1.tolist
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  L2_1 = L4_1
  L4_1 = table
  L4_1 = L4_1.sort
  L5_1 = L2_1

  function L6_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.id
    L3_2 = A1_2.id
    L2_2 = L2_2 < L3_2
    return L2_2
  end

  L4_1(L5_1, L6_1)
  return L2_1
end

-- Original source =?, lines 414-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:FilterStoreItemList]
StoreField.FilterStoreItemList = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  if A1_1 == nil then
    return A1_1
  end
  if not A2_1 then
    A2_1 = 0
  end
  if not A3_1 then
    A3_1 = 0
  end
  L4_1 = {}
  if A3_1 ~= 0 then
    L5_1 = ipairs
    L6_1 = A1_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = L9_1.baseItemId
      if L10_1 == A3_1 then
        L10_1 = table
        L10_1 = L10_1.insert
        L11_1 = L4_1
        L12_1 = L9_1
        L10_1(L11_1, L12_1)
      end
    end
  else
    L4_1 = A1_1
  end
  L5_1 = {}
  if A2_1 ~= 0 then
    L6_1 = ipairs
    L7_1 = L4_1
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    for L9_1, L10_1 in L6_1, L7_1, L8_1 do
      L11_1 = Server
      L11_1 = L11_1.InventoryServer
      L12_1 = L11_1
      L11_1 = L11_1.GetMPFitArmIdListByItemId
      L13_1 = L10_1.baseItemId
      L11_1 = L11_1(L12_1, L13_1)
      if L11_1 then
        L12_1 = table
        L12_1 = L12_1.contains
        L13_1 = L11_1
        L14_1 = A2_1
        L12_1 = L12_1(L13_1, L14_1)
        if L12_1 then
          L12_1 = table
          L12_1 = L12_1.insert
          L13_1 = L5_1
          L14_1 = L10_1
          L12_1(L13_1, L14_1)
        end
      end
    end
  else
    L5_1 = L4_1
  end
  return L5_1
end

-- Original source =?, lines 448-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetIsOpeningBox]
StoreField.GetIsOpeningBox = function(A0_1)
  local L1_1
  L1_1 = A0_1._bIsOpeningBox
  return L1_1
end

-- Original source =?, lines 452-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetIsOpeningBox]
StoreField.SetIsOpeningBox = function(A0_1, A1_1)
  A0_1._bIsOpeningBox = A1_1
end

-- Original source =?, lines 458-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:InitSafeBoxInfo]
StoreField.InitSafeBoxInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  A0_1._SafeBoxInfo = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "SafeAndCardPackConfig"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L2_1 = ipairs
    L3_1 = L1_1
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = L6_1.Type
      if L7_1 == 1 then
        L7_1 = table
        L7_1 = L7_1.insert
        L8_1 = A0_1._SafeBoxInfo
        L9_1 = L6_1
        L7_1(L8_1, L9_1)
      end
    end
    L2_1 = table
    L2_1 = L2_1.sort
    L3_1 = A0_1._SafeBoxInfo
    
    function L4_1(A0_2, A1_2)
      local L2_2, L3_2
      L2_2 = A0_2.ID
      L3_2 = A1_2.ID
      L2_2 = L2_2 < L3_2
      return L2_2
    end
    
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 475-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetSafeBoxInfo]
StoreField.GetSafeBoxInfo = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "[Store] StoreField:GetSafeBoxInfo"
  L1_1(L2_1)
  L1_1 = A0_1._SafeBoxInfo
  return L1_1
end

-- Original source =?, lines 480-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetSafeBoxEnduranceInfo]
StoreField.GetSafeBoxEnduranceInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = _ENV
  L2_1 = "[Store] StoreField:GetSafeBoxEnduranceInfo"
  L1_1(L2_1)
  L1_1 = A0_1._SafeBoxInfo
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.InitSafeBoxInfo
    L1_1(L2_1)
  end
  L1_1 = {}
  A0_1._activationItemList = L1_1
  L1_1 = _UPVALUE1_.pairs
  L2_1 = A0_1._SafeBoxInfo
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_.ItemBase
    L7_1 = L6_1
    L6_1 = L6_1.New
    L8_1 = _UPVALUE1_.tonumber
    L9_1 = L5_1.VirtualItemID
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
    L7_1 = _UPVALUE1_.declare_if_nil
    L8_1 = A0_1._activationItemList
    L9_1 = L6_1.id
    L10_1 = L6_1
    L7_1(L8_1, L9_1, L10_1)
  end
end

-- Original source =?, lines 496-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:CheckVideoNeedAutoPlay]
StoreField.CheckVideoNeedAutoPlay = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1.AutoPlayVideoList
  if L2_1 ~= nil then
    L2_1 = A0_1.AutoPlayVideoList
    L2_1 = #L2_1
    if not (L2_1 <= 0) then
      goto lbl_10
    end
  end
  L2_1 = true
  do return L2_1 end
  ::lbl_10::
  L2_1 = pairs
  L3_1 = A0_1.AutoPlayVideoList
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 == A1_1 then
      L7_1 = false
      return L7_1
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 509-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetVideoAutoPlay]
StoreField.SetVideoAutoPlay = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1.AutoPlayVideoList
  if L2_1 == nil then
    L2_1 = {}
    A0_1.AutoPlayVideoList = L2_1
  end
  L2_1 = table
  L2_1 = L2_1.insert
  L3_1 = A0_1.AutoPlayVideoList
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 517-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:ResetVideoAutoPlay]
StoreField.ResetVideoAutoPlay = function(A0_1)
  local L1_1
  L1_1 = {}
  A0_1.AutoPlayVideoList = L1_1
end

-- Original source =?, lines 522-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:TimeStringToTimeStamp]
StoreField.TimeStringToTimeStamp = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = string
  L2_1 = L2_1.match
  L3_1 = A1_1
  L4_1 = "(%d+)-(%d+)-(%d+) (%d+):(%d+):(%d+)"
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1 = L2_1(L3_1, L4_1)
  L8_1 = os
  L8_1 = L8_1.time
  L9_1 = {}
  L9_1.year = L2_1
  L9_1.month = L3_1
  L9_1.day = L4_1
  L9_1.hour = L5_1
  L9_1.min = L6_1
  L9_1.sec = L7_1
  L8_1 = L8_1(L9_1)
  return L8_1
end

-- Original source =?, lines 528-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetShopLotteryData]
StoreField.GetShopLotteryData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = A0_1._currentLotteryInfo
  if not L3_1 then
    L3_1 = Server
    L3_1 = L3_1.StoreServer
    L4_1 = L3_1
    L3_1 = L3_1.GetDrawByType
    L5_1 = 3
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = L3_1[1]
    A0_1._currentLotteryInfo = L4_1
  end
  L3_1 = Server
  L3_1 = L3_1.StoreServer
  L4_1 = L3_1
  L3_1 = L3_1.GetDictStoreLotteryProbDistributionItems
  L3_1 = L3_1(L4_1)
  A0_1.LotteryProbDistributionTable = L3_1
  L3_1 = A0_1._currentLotteryInfo
  L4_1 = A0_1.LotteryProbDistributionTable
  return L3_1, L4_1
end

-- Original source =?, lines 573-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetShopLotteryDataByTabID]
StoreField.GetShopLotteryDataByTabID = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = 1
  if A1_1 ~= nil then
    L3_1 = A1_1
  end
  L4_1 = Server
  L4_1 = L4_1.StoreServer
  L5_1 = L4_1
  L4_1 = L4_1.GetDrawByType
  L6_1 = 3
  L4_1, L5_1 = L4_1(L5_1, L6_1)
  L6_1 = {}
  if A2_1 then
    L6_1 = L5_1
  else
    L6_1 = L4_1
  end
  L7_1 = #L6_1
  if L3_1 <= L7_1 then
    L7_1 = L6_1[L3_1]
    A0_1._currentLotteryInfo = L7_1
  end
  L7_1 = {}
  A0_1.LotteryProbDistributionTable = L7_1
  L7_1 = A0_1._currentLotteryInfo
  if L7_1 ~= nil then
    L7_1 = Server
    L7_1 = L7_1.StoreServer
    L8_1 = L7_1
    L7_1 = L7_1.GetDictStoreLotteryProbDistributionItemsByLotteryID
    L9_1 = A0_1._currentLotteryInfo
    L9_1 = L9_1.LotteryId
    L7_1 = L7_1(L8_1, L9_1)
    A0_1.LotteryProbDistributionTable = L7_1
  end
  L7_1 = A0_1._currentLotteryInfo
  L8_1 = A0_1.LotteryProbDistributionTable
  return L7_1, L8_1
end

-- Original source =?, lines 598-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetShopLotteryDataByLotteryID]
StoreField.GetShopLotteryDataByLotteryID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = Server
  L2_1 = L2_1.StoreServer
  L3_1 = L2_1
  L2_1 = L2_1.GetDrawByType
  L4_1 = 3
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 ~= nil then
    L3_1 = pairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1.LotteryId
      if L8_1 == A1_1 then
        A0_1._currentLotteryInfo = L7_1
      end
    end
  end
  L3_1 = Server
  L3_1 = L3_1.StoreServer
  L4_1 = L3_1
  L3_1 = L3_1.GetDictStoreLotteryProbDistributionItemsByLotteryID
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  A0_1.LotteryProbDistributionTable = L3_1
  L3_1 = A0_1._currentLotteryInfo
  L4_1 = A0_1.LotteryProbDistributionTable
  return L3_1, L4_1
end

-- Original source =?, lines 613-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetCurCost]
StoreField.GetCurCost = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = 0
  L3_1 = {}
  L4_1 = next
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = Facade
    L4_1 = L4_1.TableManager
    L5_1 = L4_1
    L4_1 = L4_1.GetTable
    L6_1 = "LotteryProbDistribution"
    L4_1 = L4_1(L5_1, L6_1)
    L3_1 = L4_1
    L4_1 = L3_1[A1_1]
    if L4_1 then
      L5_1 = L4_1.Cost
      if L5_1 then
        L2_1 = L4_1.Cost
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 627-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetAllCost]
StoreField.GetAllCost = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = 0
  L3_1 = {}
  L5_1 = A0_1
  L4_1 = A0_1.GetShopLotteryData
  L4_1, L5_1 = L4_1(L5_1)
  if L4_1 then
    L6_1 = next
    L7_1 = L3_1
    L6_1 = L6_1(L7_1)
    if not L6_1 then
      L6_1 = Facade
      L6_1 = L6_1.TableManager
      L7_1 = L6_1
      L6_1 = L6_1.GetTable
      L8_1 = "LotteryProbDistribution"
      L6_1 = L6_1(L7_1, L8_1)
      L3_1 = L6_1
      L6_1 = 1
      L7_1 = A1_1
      L8_1 = 1
      for L9_1 = L6_1, L7_1, L8_1 do
        L10_1 = L3_1[L9_1]
        if L10_1 then
          L11_1 = L10_1.Cost
          if L11_1 then
            L11_1 = L10_1.Cost
            L2_1 = L2_1 + L11_1
          end
        end
      end
    end
  end
  L6_1 = L2_1 or L6_1
  if not L2_1 then
    L6_1 = 0
  end
  return L6_1
end

-- Original source =?, lines 646-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetRewardPropList]
StoreField.GetRewardPropList = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    if L7_1 then
      L8_1 = L7_1.id
      if L8_1 then
        L8_1 = L7_1.id
        L8_1 = L2_1[L8_1]
        if L8_1 then
          L8_1 = L7_1.id
          L9_1 = L7_1.id
          L9_1 = L2_1[L9_1]
          L9_1 = L9_1 + 1
          L2_1[L8_1] = L9_1
        else
          L8_1 = L7_1.id
          L2_1[L8_1] = 1
        end
      end
    end
  end
  L3_1 = {}
  L4_1 = pairs
  L5_1 = L2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L7_1
    L10_1 = ":"
    L11_1 = L8_1
    L9_1 = L9_1 .. L10_1 .. L11_1
    L10_1 = table
    L10_1 = L10_1.insert
    L11_1 = L3_1
    L12_1 = L9_1
    L10_1(L11_1, L12_1)
  end
  L4_1 = table
  L4_1 = L4_1.concat
  L5_1 = L3_1
  L6_1 = ","
  return L4_1(L5_1, L6_1)
end

-- Original source =?, lines 666-669.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetResourceCommercializationById]
StoreField.GetResourceCommercializationById = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = tostring
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  A1_1 = L2_1
  L2_1 = Facade
  L2_1 = L2_1.TableManager
  L3_1 = L2_1
  L2_1 = L2_1.GetRowByKey
  L4_1 = "Resource/ResourceCommercializationTable"
  L5_1 = A1_1
  return L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 671-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetRewardProps]
StoreField.SetRewardProps = function(A0_1, A1_1)
  local L2_1
  L2_1 = A1_1 or nil
  if not A1_1 then
    L2_1 = {}
  end
  A0_1.rewardProps = L2_1
end

-- Original source =?, lines 675-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetRewardProps]
StoreField.GetRewardProps = function(A0_1)
  local L1_1
  L1_1 = A0_1.rewardProps
  return L1_1
end

-- Original source =?, lines 680-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetLotteryData]
StoreField.SetLotteryData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "StoreField:SetLotteryData"
  L2_1(L3_1)
  L2_1 = A1_1.result
  if L2_1 == 0 then
    L2_1 = _ENV
    L3_1 = "StoreField:SetLotteryData: Update data"
    L2_1(L3_1)
    L2_1 = A1_1.lottery_pool_info
    A0_1.lotteryPoolInfoArray = L2_1
    L2_1 = A0_1.lotteryPoolInfoArray
    if L2_1 then
      L2_1 = _UPVALUE1_.pairs
      L3_1 = A0_1.lotteryPoolInfoArray
      L2_1, L3_1, L4_1 = L2_1(L3_1)
      for L5_1, L6_1 in L2_1, L3_1, L4_1 do
        if L6_1 then
          L7_1 = A0_1.lotteryPoolInfoMap
          L8_1 = L6_1.lottery_id
          L7_1[L8_1] = L6_1
        end
      end
    end
  end
end

-- Original source =?, lines 697-699.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetLotteryPoolInfoMap]
StoreField.GetLotteryPoolInfoMap = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.lotteryPoolInfoMap
  L2_1 = A0_1.lotteryPoolInfoArray
  return L1_1, L2_1
end

-- Original source =?, lines 701-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetLottertPoolInfoMap]
StoreField.SetLottertPoolInfoMap = function(A0_1, A1_1)
  A0_1.lotteryPoolInfoMap = A1_1
end

-- Original source =?, lines 706-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetMandelDrawItemList]
StoreField.GetMandelDrawItemList = function(A0_1)
  local L1_1
  L1_1 = A0_1._mandelDrawItemList
  return L1_1
end

-- Original source =?, lines 711-713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetMandelDrawItemList]
StoreField.SetMandelDrawItemList = function(A0_1, A1_1)
  A0_1._mandelDrawItemList = A1_1
end

-- Original source =?, lines 716-718.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetCanPlayMusic]
StoreField.GetCanPlayMusic = function(A0_1)
  local L1_1
  L1_1 = A0_1._canPlay
  return L1_1
end

-- Original source =?, lines 721-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetCanPlayMusic]
StoreField.SetCanPlayMusic = function(A0_1, A1_1)
  A0_1._canPlay = A1_1
end

-- Original source =?, lines 726-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetCanPlayLNMusic]
StoreField.GetCanPlayLNMusic = function(A0_1)
  local L1_1
  L1_1 = A0_1._canLNPlay
  return L1_1
end

-- Original source =?, lines 731-733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetCanPlayLNMusic]
StoreField.SetCanPlayLNMusic = function(A0_1, A1_1)
  A0_1._canLNPlay = A1_1
end

-- Original source =?, lines 736-738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetReopenNMRulePop]
StoreField.GetReopenNMRulePop = function(A0_1)
  local L1_1
  L1_1 = A0_1._bReopenNMRulePop
  return L1_1
end

-- Original source =?, lines 744-746.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetReopenNMRulePop]
StoreField.SetReopenNMRulePop = function(A0_1, A1_1)
  A0_1._bReopenNMRulePop = A1_1
end

-- Original source =?, lines 748-751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetCanMandelStopAudio]
StoreField.GetCanMandelStopAudio = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "StoreField:GetCanMandelStopAudio"
  L3_1 = A0_1._canMandelStopAudio
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._canMandelStopAudio
  return L1_1
end

-- Original source =?, lines 754-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetCanMandelStopAudio]
StoreField.SetCanMandelStopAudio = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "StoreField:SetCanMandelStopAudio"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1._canMandelStopAudio = A1_1
end

-- Original source =?, lines 760-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetCurMusicName]
StoreField.SetCurMusicName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1._curMusicName
  if L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.SoundManager
    L3_1 = L2_1
    L2_1 = L2_1.StopUIAudioEvent
    L4_1 = A0_1._curMusicName
    L2_1(L3_1, L4_1)
  end
  A0_1._curMusicName = A1_1
end

-- Original source =?, lines 767-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetCurMusicName]
StoreField.GetCurMusicName = function(A0_1)
  local L1_1
  L1_1 = A0_1._curMusicName
  return L1_1
end

-- Original source =?, lines 772-774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetCurMandelMusicName]
StoreField.SetCurMandelMusicName = function(A0_1, A1_1)
  A0_1._curMandelMusicName = A1_1
end

-- Original source =?, lines 776-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetCurMandelMusicName]
StoreField.GetCurMandelMusicName = function(A0_1)
  local L1_1
  L1_1 = A0_1._curMandelMusicName
  return L1_1
end

-- Original source =?, lines 781-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetIsToPricePool]
StoreField.SetIsToPricePool = function(A0_1, A1_1)
  A0_1._toPricePool = A1_1
end

-- Original source =?, lines 785-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetIsToPricePool]
StoreField.GetIsToPricePool = function(A0_1)
  local L1_1
  L1_1 = A0_1._toPricePool
  return L1_1
end

-- Original source =?, lines 790-792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetTabVedioPlayed]
StoreField.SetTabVedioPlayed = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._hasTabVedioPlayed
  L2_1[A1_1] = true
end

-- Original source =?, lines 794-799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetTabVedioPlayed]
StoreField.GetTabVedioPlayed = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._hasTabVedioPlayed
  L2_1 = L2_1[A1_1]
  if L2_1 then
    L2_1 = A0_1._hasTabVedioPlayed
    L2_1 = L2_1[A1_1]
    if L2_1 == true then
      L2_1 = true
      return L2_1
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 801-804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetLotteryTabNum]
StoreField.SetLotteryTabNum = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  A0_1._lotteryTabNum = A1_1
  L2_1 = _ENV
  L3_1 = "Set  _lotteryTabNum: "
  L4_1 = A0_1._lotteryTabNum
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 806-809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetLotteryTabNum]
StoreField.GetLotteryTabNum = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "Get  _lotteryTabNum: "
  L3_1 = A0_1._lotteryTabNum
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._lotteryTabNum
  return L1_1
end

-- Original source =?, lines 811-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetFallingEggFirstConfig]
StoreField.GetFallingEggFirstConfig = function(A0_1)
  local L1_1
  L1_1 = A0_1._fallingEggFirst
  return L1_1
end

-- Original source =?, lines 816-818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:SetStoreItemBox]
StoreField.SetStoreItemBox = function(A0_1, A1_1)
  A0_1._StoreItem = A1_1
end

-- Original source =?, lines 820-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreField][string:GetStoreItemBox]
StoreField.GetStoreItemBox = function(A0_1)
  local L1_1
  L1_1 = A0_1._StoreItem
  return L1_1
end

return StoreField
