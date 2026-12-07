-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer = {}

-- Original source =?, lines 19-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoFetchInvLabelData]
InventoryServer.DoFetchInvLabelData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = {}
  A0_1._markProps = L2_1
  L2_1 = _ENV
  L3_1 = "[InventoryServer]:DoFetchInvLabelData"
  L2_1(L3_1)

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = _ENV
    L2_2 = "[InventoryServer]:DoFetchInvLabelData - res.result "
    L3_2 = A0_2.result
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.marked_props
      L2_2 = _UPVALUE1_.ipairs
      L3_2 = L1_2
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = A0_1._markProps
        L8_2 = L6_2.prop
        L8_2 = L8_2.id
        L7_2[L8_2] = L6_2
      end
      L2_2 = _UPVALUE1_.Server
      L2_2 = L2_2.AuctionServer
      L2_2 = L2_2.Events
      L2_2 = L2_2.evtGenCollectionList
      L3_2 = L2_2
      L2_2 = L2_2.Invoke
      L2_2(L3_2)
    else
    end
    L1_2 = _UPVALUE3_
    if L1_2 then
      L1_2 = _UPVALUE3_
      L1_2()
    end
  end

  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSPlayerInfoGetMarkPropsReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OnLoadingGame2Frontend].<upvalue:(*no name)>
InventoryServer.OnLoadingGame2Frontend = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "InventoryServer"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 40-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:Ctor].<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>
InventoryServer.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  A0_1.bScav = false
  A0_1._lastUseItemId = 0
  L1_1 = Get
  L2_1 = _UPVALUE1_.GetWorld
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L1_1 = L1_1.bIsInventoryAutoOrganize
  A0_1._bAutoSort = L1_1
  L1_1 = {}
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtUpdateItemCapacity"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtUpdateItemCapacity = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtSlotSpaceChange"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSlotSpaceChange = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtItemMove"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtItemMove = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtItemMoveBatch"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtItemMoveBatch = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtItemMoveFail"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtItemMoveFail = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtSlotTagChange"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSlotTagChange = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtExtensionBoxRes"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtExtensionBoxRes = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.Events.evtCurrencyUpdated"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtCurrencyUpdated = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtInventoryFetchFinished"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtInventoryFetchFinished = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtFreshEditModeChange"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtFreshEditModeChange = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtSupplyDataUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSupplyDataUpdate = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtPostUpdateDeposData"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtPostUpdateDeposData = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtItemRepaireSuccess"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtItemRepaireSuccess = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtItemMarkStatusChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtItemMarkStatusChanged = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtItemMarkFailed"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtItemMarkFailed = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtItemUseRes"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtItemUseRes = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtExtItemUpgraded"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtExtItemUpgraded = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtAllCarryItemsWeightChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtAllCarryItemsWeightChanged = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtPostSortMultiPos"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtPostSortMultiPos = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtPostMPDataInit"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtPostMPDataInit = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtPostMPDataChange"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtPostMPDataChange = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "ArmedForceServer.evtMPDataChangedFromWeaponModify"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMPDataChangedFromWeaponModify = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtMPItemUseRes"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMPItemUseRes = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtNotifyExtOrderChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtNotifyExtOrderChanged = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtCurrencyDataUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtCurrencyDataUpdate = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtCurrencyDataInit"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtCurrencyDataInit = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtCurrencyMaxLimitKeyFrame"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtCurrencyMaxLimitKeyFrame = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtPostUpdateVirtualDeposData"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtPostUpdateVirtualDeposData = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtSituationBtnStatusChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSituationBtnStatusChanged = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtArrangeFaild"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtArrangeFaild = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtLocalMoveResult"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtLocalMoveResult = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtRenewalSuccess"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtRenewalSuccess = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtPostSOLMeleeDataChange"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtPostSOLMeleeDataChange = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtRecoveryAmountUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtRecoveryAmountUpdate = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "InventoryServer.evtPokerListChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtPokerListChanged = L2_1
  A0_1.Events = L1_1
  L1_1 = {}
  A0_1.Items = L1_1
  L1_1 = {}
  A0_1._mapGid2Items = L1_1
  L1_1 = {}
  A0_1._allItemSlots = L1_1
  L1_1 = {}
  A0_1._weaponSkinSetups = L1_1
  L1_1 = _UPVALUE2_.CheckRunWarehouseLogic
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._SetupInGameConfig
    L3_1 = false
    L1_1(L2_1, L3_1)
  else
    L2_1 = A0_1
    L1_1 = A0_1._SetupInGameConfig
    L3_1 = true
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE1_.EEditMode
  L1_1 = L1_1.Normal
  A0_1.curEditMode = L1_1
  L1_1 = {}
  A0_1._itemMoveCmdBuffer = L1_1
  L1_1 = {}
  A0_1._allRecParts = L1_1
  L1_1 = {}
  A0_1._allWeaponParts = L1_1
  L1_1 = {}
  A0_1._allDisabledParts = L1_1
  L1_1 = {}
  A0_1.newItemGids = L1_1
  L1_1 = {}
  A0_1._curAllItemsWeight = L1_1
  L1_1 = {}
  A0_1._curContainerItemsWeight = L1_1
  L1_1 = _UPVALUE1_.ELoadState
  L1_1 = L1_1.Normal
  A0_1._loadState = L1_1
  L1_1 = {}
  A0_1._meleeWeapons = L1_1
end

-- Original source =?, lines 45-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ToggleItemMarkStatus]
InventoryServer.ToggleItemMarkStatus = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = A0_1
  L3_1 = A0_1.CheckItemMarked
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  L5_1 = A0_1
  L4_1 = A0_1.MarkItemLabel
  L6_1 = A1_1
  L7_1 = not L3_1
  L8_1 = A2_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckItemMarked]
InventoryServer.CheckItemMarked = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._markProps
  L2_1 = L2_1[A1_1]
  L2_1 = L2_1 ~= nil
  return L2_1
end

-- Original source =?, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetItemMarkProp]
InventoryServer.GetItemMarkProp = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._markProps
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetAllItemMarkProps]
InventoryServer.GetAllItemMarkProps = function(A0_1)
  local L1_1
  L1_1 = A0_1._markProps
  return L1_1
end

-- Original source =?, lines 69-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:MarkItemsLabel]
InventoryServer.MarkItemsLabel = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L6_1 = #A1_1
  if L6_1 ~= 0 then
    L6_1 = #A1_1
    L7_1 = #A2_1
    if L6_1 == L7_1 then
      goto lbl_10
    end
  end
  L6_1 = false
  do return L6_1 end
  ::lbl_10::

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.situation_id
      L1_2 = L1_2 ~= ""
      if L1_2 then
        L2_2 = A0_1._situationBtnStatuss
        L3_2 = A0_2.situation_id
        L2_2[L3_2] = true
        L2_2 = LuaGlobalEvents
        L2_2 = L2_2.evtServerShowTip
        L3_2 = L2_2
        L2_2 = L2_2.Invoke
        L4_2 = ServerTipCode
        L4_2 = L4_2.markLackofItems
        L2_2(L3_2, L4_2)
      end
      L2_2 = ipairs
      L3_2 = A0_2.marked_props
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = L6_2.prop
        L7_2 = L7_2.id
        L8_2 = _UPVALUE2_.GetItemConfigById
        L9_2 = L7_2
        L8_2 = L8_2(L9_2)
        L9_2 = L6_2.mark_kind
        L10_2 = MarkChangeType
        L10_2 = L10_2.MarkChangeType_Add
        if L9_2 == L10_2 then
          L9_2 = declare_if_nil
          L10_2 = A0_1._markProps
          L11_2 = L7_2
          L12_2 = {}
          L9_2(L10_2, L11_2, L12_2)
          L9_2 = A0_1._markProps
          L9_2[L7_2] = L6_2
          if not L1_2 and L8_2 then
            L9_2 = LuaGlobalEvents
            L9_2 = L9_2.evtServerShowTip
            L10_2 = L9_2
            L9_2 = L9_2.Invoke
            L11_2 = string
            L11_2 = L11_2.format
            L12_2 = ServerTipCode
            L12_2 = L12_2.MarkItem
            L13_2 = L8_2.Name
            L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
            L9_2(L10_2, L11_2, L12_2, L13_2)
          end
        else
          L9_2 = L6_2.mark_kind
          L10_2 = MarkChangeType
          L10_2 = L10_2.MarkChangeType_Del
          if L9_2 == L10_2 then
            L9_2 = A0_1._markProps
            L9_2[L7_2] = nil
            if not L1_2 and L8_2 then
              L9_2 = LuaGlobalEvents
              L9_2 = L9_2.evtServerShowTip
              L10_2 = L9_2
              L9_2 = L9_2.Invoke
              L11_2 = string
              L11_2 = L11_2.format
              L12_2 = ServerTipCode
              L12_2 = L12_2.UnmarkItem
              L13_2 = L8_2.Name
              L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
              L9_2(L10_2, L11_2, L12_2, L13_2)
            end
          end
        end
        L9_2 = A0_1.Events
        L9_2 = L9_2.evtItemMarkStatusChanged
        L10_2 = L9_2
        L9_2 = L9_2.Invoke
        L11_2 = L7_2
        L9_2(L10_2, L11_2)
      end
    else
      L1_2 = A0_2.result
      L2_2 = Err
      L2_2 = L2_2.PlayerInfoMarkOverLimit
      if L1_2 == L2_2 then
        L1_2 = LuaGlobalEvents
        L1_2 = L1_2.evtServerShowTip
        L2_2 = L1_2
        L1_2 = L1_2.Invoke
        L3_2 = ServerTipCode
        L3_2 = L3_2.MarkFull
        L1_2(L2_2, L3_2)
      else
        L1_2 = Facade
        L1_2 = L1_2.ProtoManager
        L2_2 = L1_2
        L1_2 = L1_2.ManuelHandleErrCode
        L3_2 = A0_2
        L1_2(L2_2, L3_2)
      end
      L1_2 = _UPVALUE3_
      if L1_2 then
        L1_2 = ipairs
        L2_2 = _UPVALUE3_
        L1_2, L2_2, L3_2 = L1_2(L2_2)
        for L4_2, L5_2 in L1_2, L2_2, L3_2 do
          L6_2 = A0_1.Events
          L6_2 = L6_2.evtItemMarkFailed
          L7_2 = L6_2
          L6_2 = L6_2.Invoke
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
        end
      end
    end
    L1_2 = _UPVALUE4_
    if L1_2 then
      L1_2 = _UPVALUE4_
      L2_2 = A0_2
      L1_2(L2_2)
    end
  end

  L7_1 = pb
  L7_1 = L7_1.CSPlayerInfoMarkChangeReq
  L8_1 = L7_1
  L7_1 = L7_1.New
  L7_1 = L7_1(L8_1)
  L8_1 = {}
  L7_1.mark_prop_list = L8_1
  L8_1 = {}
  L7_1.unmark_prop_list = L8_1
  if A4_1 and A3_1 then
    L8_1 = table
    L8_1 = L8_1.concat
    L9_1 = A4_1
    L10_1 = "_"
    L8_1 = L8_1(L9_1, L10_1)
    L7_1.situation_id = L8_1
  end
  L8_1 = ipairs
  L9_1 = A1_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = {}
    L14_1 = {}
    L14_1.id = L12_1
    L13_1.prop = L14_1
    L14_1 = A2_1[L11_1]
    L13_1.mark_num = L14_1
    if A3_1 then
      L14_1 = table
      L14_1 = L14_1.insert
      L15_1 = L7_1.mark_prop_list
      L16_1 = L13_1
      L14_1(L15_1, L16_1)
    else
      L14_1 = table
      L14_1 = L14_1.insert
      L15_1 = L7_1.unmark_prop_list
      L16_1 = L13_1
      L14_1(L15_1, L16_1)
    end
  end
  L9_1 = L7_1
  L8_1 = L7_1.Request
  L10_1 = L6_1
  L11_1 = {}
  L11_1.bShowErrTip = false
  L11_1.bEnableHighFrequency = true
  L8_1(L9_1, L10_1, L11_1)
end

-- Original source =?, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OnInitServer]
InventoryServer.OnInitServer = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1._BindPbListener
  L1_1(L2_1)
end

-- Original source =?, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:Update]
InventoryServer.Update = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.TickSyncItemMove
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 148-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:MarkItemLabel]
InventoryServer.MarkItemLabel = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L5_1 = A0_1
  L4_1 = A0_1.MarkItemsLabel
  L6_1 = {}
  L7_1 = A1_1
  L6_1[1] = L7_1
  L7_1 = {}
  L8_1 = -1
  L7_1[1] = L8_1
  L8_1 = A2_1
  L9_1 = nil
  L10_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 151-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:FetchServerData]
InventoryServer.FetchServerData = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.FetchAllItems
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.DoFetchInvLabelData
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.DoFetchSituationBtnStatuss
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.FetchServerData_MP
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.FetchServerData_Challenge
  L1_1(L2_1)
end

-- Original source =?, lines 153-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoFetchSituationBtnStatuss]
InventoryServer.DoFetchSituationBtnStatuss = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = ipairs
      L2_2 = A0_2.button_status_list
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = A0_1._situationBtnStatuss
        L7_2 = L5_2.situation_id
        L8_2 = L5_2.has_been_clicked
        L6_2[L7_2] = L8_2
        L6_2 = _UPVALUE2_
        if L6_2 then
          L6_2 = ipairs
          L7_2 = _UPVALUE2_
          L6_2, L7_2, L8_2 = L6_2(L7_2)
          for L9_2, L10_2 in L6_2, L7_2, L8_2 do
            L11_2 = A0_1.Events
            L11_2 = L11_2.evtSituationBtnStatusChanged
            L12_2 = L11_2
            L11_2 = L11_2.Invoke
            L13_2 = L10_2
            L11_2(L12_2, L13_2)
          end
        end
      end
    end
  end

  L3_1 = pb
  L3_1 = L3_1.CSPlayerInfoAddButtonHasBeenClickedReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  if A1_1 then
    L3_1.situation_id_list = A1_1
  end
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L7_1 = {}
  L7_1.bShowErrTip = false
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OnDestroyServer]
InventoryServer.OnDestroyServer = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.RemoveAllLuaEvent
  L1_1(L2_1)
end

-- Original source =?, lines 164-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_BindPbListener]
InventoryServer.BindPbListener = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSDepositChangeNtf"
  L4_1 = A0_1._OnCSDepositChangeNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSRollDepositChangeNtf"
  L4_1 = A0_1._OnCSRollDepositChangeNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSMeleeUnlockChangeNtf"
  L4_1 = A0_1._OnCSMeleeUnlockChangeNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSMPDepositDataChangeNtf"
  L4_1 = A0_1._OnCSMPDepositChangeNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSPlayerInfoAddButtonChangedNtf"
  L4_1 = A0_1._OnCSPlayerInfoAddButtonChangedNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSPlayerInfoWishListChangedNtf"
  L4_1 = A0_1._OnCSPlayerInfoWishListChangedNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = ItemBase
  L3_1 = L3_1.EItemRemoved
  L4_1 = A0_1._OnItemRemoved
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.CollectionServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtFetchCollectionData
  L4_1 = A0_1.OnFetchCollectionData
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.CollectionServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtUpdateCollectionData
  L4_1 = A0_1.OnUpdateCollectionData
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Facade
  L3_1 = L3_1.ProtoManager
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnRelayConnected
  L4_1 = A0_1._OnRelayConnected
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 175-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoFetchSituationBtnStatus]
InventoryServer.DoFetchSituationBtnStatus = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  if A1_1 then
    L2_1 = table
    L2_1 = L2_1.isempty
    L3_1 = A1_1
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_1 = table
  L2_1 = L2_1.concat
  L3_1 = A1_1
  L4_1 = "_"
  L2_1 = L2_1(L3_1, L4_1)
  L4_1 = A0_1
  L3_1 = A0_1.DoFetchSituationBtnStatuss
  L5_1 = {}
  L6_1 = L2_1
  L5_1[1] = L6_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 177-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_OnRelayConnected]
InventoryServer.OnRelayConnected = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.FetchServerData_MP
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.DoFetchInvLabelData
  L1_1(L2_1)
end

-- Original source =?, lines 182-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OnFetchCollectionData]
InventoryServer.OnFetchCollectionData = function(A0_1)
  local L1_1
end

-- Original source =?, lines 184-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckAddButtonStatus]
InventoryServer.CheckAddButtonStatus = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  if A1_1 then
    L2_1 = table
    L2_1 = L2_1.concat
    L3_1 = A1_1
    L4_1 = "_"
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = A0_1._situationBtnStatuss
    L3_1 = L3_1[L2_1]
    return L3_1
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 188-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OnLoadingLogin2Frontend]
InventoryServer.OnLoadingLogin2Frontend = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "OnLoadingLogin2Frontend"
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.FetchServerData
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.LuaTickController
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L2_1 = L2_1.RegisterTick
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 193-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_OnCSPlayerInfoAddButtonChangedNtf]
InventoryServer.OnCSPlayerInfoAddButtonChangedNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A1_1.result
  if L2_1 == 0 then
    L2_1 = ipairs
    L3_1 = A1_1.situation_id_list
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = A0_1._situationBtnStatuss
      L7_1[L6_1] = true
    end
  end
end

-- Original source =?, lines 195-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OnLoadingGame2Frontend]
InventoryServer.OnLoadingGame2Frontend__L195_201 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "OnLoadingGame2Frontend"
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.FetchServerData
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1._SetupInGameConfig
  L4_1 = false
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.LuaTickController
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L2_1 = L2_1.RegisterTick
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 202-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_OnCSPlayerInfoWishListChangedNtf]
InventoryServer.OnCSPlayerInfoWishListChangedNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L2_1 = A1_1.result
  if L2_1 == 0 then
    L2_1 = {}
    L3_1 = ipairs
    L4_1 = A1_1.changed_prop_list
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1.prop_id
      L8_1 = L2_1[L8_1]
      if not L8_1 then
        L8_1 = L7_1.prop_id
        L2_1[L8_1] = L7_1
      else
        L8_1 = L7_1.prop_id
        L8_1 = L2_1[L8_1]
        L9_1 = L7_1.num
        L8_1.num = L9_1
      end
    end
    L3_1 = pairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = A0_1._markProps
      L8_1 = L8_1[L6_1]
      if L8_1 then
        L8_1 = A0_1._markProps
        L8_1 = L8_1[L6_1]
        L9_1 = L7_1.num
        L8_1.mark_num = L9_1
        L8_1 = true
        L9_1 = Facade
        L9_1 = L9_1.UIManager
        L10_1 = L9_1
        L9_1 = L9_1.GetHUDLayerController
        L9_1 = L9_1(L10_1)
        if L9_1 then
          L10_1 = L9_1.state
          if L10_1 then
            goto lbl_45
          end
        end
        L10_1 = nil
        ::lbl_45::
        if L10_1 then
          L12_1 = L10_1
          L11_1 = L10_1.HasState
          L13_1 = _UPVALUE1_.GHS_CutScene
          L11_1 = L11_1(L12_1, L13_1)
          if L11_1 then
            L8_1 = false
          end
        end
        L11_1 = _UPVALUE2_.GetItemConfigById
        L12_1 = L6_1
        L11_1 = L11_1(L12_1)
        L12_1 = L7_1.num
        if L12_1 < 0 then
          if L8_1 then
            L12_1 = LuaGlobalEvents
            L12_1 = L12_1.evtServerShowTip
            L13_1 = L12_1
            L12_1 = L12_1.Invoke
            L14_1 = string
            L14_1 = L14_1.format
            L15_1 = ServerTipCode
            L15_1 = L15_1.WishItemGetSuccess
            L16_1 = L11_1.Name
            L14_1, L15_1, L16_1, L17_1 = L14_1(L15_1, L16_1)
            L12_1(L13_1, L14_1, L15_1, L16_1, L17_1)
          end
        else
          L12_1 = L7_1.num
          if L12_1 == 0 then
            L12_1 = A0_1._markProps
            L12_1[L6_1] = nil
            if L8_1 then
              L12_1 = LuaGlobalEvents
              L12_1 = L12_1.evtServerShowTip
              L13_1 = L12_1
              L12_1 = L12_1.Invoke
              L14_1 = string
              L14_1 = L14_1.format
              L15_1 = ServerTipCode
              L15_1 = L15_1.WishItemNumReach
              L16_1 = L11_1.Name
              L14_1, L15_1, L16_1, L17_1 = L14_1(L15_1, L16_1)
              L12_1(L13_1, L14_1, L15_1, L16_1, L17_1)
            end
          else
            L12_1 = L7_1.num
            if 0 < L12_1 and L8_1 then
              L12_1 = LuaGlobalEvents
              L12_1 = L12_1.evtServerShowTip
              L13_1 = L12_1
              L12_1 = L12_1.Invoke
              L14_1 = string
              L14_1 = L14_1.format
              L15_1 = ServerTipCode
              L15_1 = L15_1.WishItemStillNeedNum
              L16_1 = L11_1.Name
              L17_1 = L7_1.num
              L14_1, L15_1, L16_1, L17_1 = L14_1(L15_1, L16_1, L17_1)
              L12_1(L13_1, L14_1, L15_1, L16_1, L17_1)
            end
          end
        end
        L12_1 = A0_1.Events
        L12_1 = L12_1.evtItemMarkStatusChanged
        L13_1 = L12_1
        L12_1 = L12_1.Invoke
        L14_1 = L6_1
        L12_1(L13_1, L14_1)
      end
    end
  end
end

-- Original source =?, lines 203-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OnLoadingFrontend2Game]
InventoryServer.OnLoadingFrontend2Game = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "OnLoadingFrontend2Game"
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.ResetServerData
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.LuaTickController
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L2_1 = L2_1.RemoveTick
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1._SetupInGameConfig
  L4_1 = true
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 213-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OnGameFlowChangeEnter]
InventoryServer.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.LobbySOLChallenge
  if A1_1 == L2_1 then
    A0_1._hasFetchSOLChallengeItems = true
    L3_1 = A0_1
    L2_1 = A0_1.ResetServerData_SOL
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1.FetchAllItems
    L2_1(L3_1)
  else
    L2_1 = EGameFlowStageType
    L2_1 = L2_1.SafeHouse
    if A1_1 == L2_1 then
      A0_1._hasFetchSOLChallengeItems = false
      L3_1 = A0_1
      L2_1 = A0_1.ResetServerData_SOL
      L2_1(L3_1)
      L3_1 = A0_1
      L2_1 = A0_1.FetchAllItems
      L2_1(L3_1)
    else
      L2_1 = EGameFlowStageType
      L2_1 = L2_1.Game
      if A1_1 == L2_1 then
        L3_1 = A0_1
        L2_1 = A0_1.ClearOldWeaponChangeDatas
        L2_1(L3_1)
      end
    end
  end
end

-- Original source =?, lines 237-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_SetupInGameConfig]
InventoryServer.SetupInGameConfig = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "SetupInGameConfig"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  if A1_1 then
    L2_1 = _UPVALUE1_.ESlotType
    L3_1 = _UPVALUE1_.ESlotType
    L3_1 = L3_1.None
    L2_1.PVEMainWeaponLeft = L3_1
    L2_1 = _UPVALUE1_.ESlotType
    L3_1 = _UPVALUE1_.ESlotType
    L3_1 = L3_1.None
    L2_1.PVEMainWeaponRight = L3_1
    L2_1 = _UPVALUE1_.EActualSlotType
    L3_1 = _UPVALUE1_.ESlotType
    L3_1 = L3_1.None
    L2_1.PVEMainWeaponLeft = L3_1
    L2_1 = _UPVALUE1_.EActualSlotType
    L3_1 = _UPVALUE1_.ESlotType
    L3_1 = L3_1.None
    L2_1.PVEMainWeaponRight = L3_1
  else
    L2_1 = _UPVALUE1_.ESlotType
    L3_1 = _UPVALUE2_
    L2_1.PVEMainWeaponLeft = L3_1
    L2_1 = _UPVALUE1_.ESlotType
    L3_1 = _UPVALUE3_
    L2_1.PVEMainWeaponRight = L3_1
    L2_1 = _UPVALUE1_.EActualSlotType
    L3_1 = _UPVALUE2_
    L2_1.PVEMainWeaponLeft = L3_1
    L2_1 = _UPVALUE1_.EActualSlotType
    L3_1 = _UPVALUE3_
    L2_1.PVEMainWeaponRight = L3_1
  end
end

-- Original source =?, lines 263-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ResetServerData]
InventoryServer.ResetServerData = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.ResetServerData_MP
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.ResetServerData_SOL
  L1_1(L2_1)
  L1_1 = {}
  A0_1._currencyId2Num = L1_1
end

-- Original source =?, lines 295-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ResetServerData_SOL]
InventoryServer.ResetServerData_SOL = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1._allItemSlots
  if L1_1 then
    L1_1 = pairs
    L2_1 = A0_1._allItemSlots
    L1_1, L2_1, L3_1 = L1_1(L2_1)
    for L4_1, L5_1 in L1_1, L2_1, L3_1 do
      L6_1 = ESlotGroup
      L6_1 = L6_1.MPApply
      if L4_1 ~= L6_1 then
        L6_1 = A0_1.Items
        L7_1 = {}
        L6_1[L4_1] = L7_1
        L6_1 = A0_1._mapGid2Items
        L7_1 = {}
        L6_1[L4_1] = L7_1
        L6_1 = A0_1._allItemSlots
        L7_1 = {}
        L6_1[L4_1] = L7_1
        L6_1 = A0_1._allRecParts
        L7_1 = {}
        L6_1[L4_1] = L7_1
        L6_1 = A0_1._allWeaponParts
        L7_1 = {}
        L6_1[L4_1] = L7_1
        L6_1 = _UPVALUE1_
        L7_1 = "clear slot group success, groupId:"
        L8_1 = L4_1
        L6_1(L7_1, L8_1)
      end
    end
  end
  L1_1 = {}
  A0_1._allDisabledParts = L1_1
  L1_1 = {}
  A0_1._weaponSkinSetups = L1_1
  L1_1 = EEditMode
  L1_1 = L1_1.Normal
  A0_1.curEditMode = L1_1
  L1_1 = {}
  A0_1._itemMoveCmdBuffer = L1_1
  L1_1 = {}
  A0_1.newItemGids = L1_1
  L1_1 = {}
  A0_1._curAllItemsWeight = L1_1
  L1_1 = {}
  A0_1._curContainerItemsWeight = L1_1
end

-- Original source =?, lines 327-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetAllSlots]
InventoryServer.GetAllSlots = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = ESlotGroup
  L4_1 = L4_1.Player
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = A0_1._allItemSlots
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L2_1 = {}
  end
  return L2_1
end

-- Original source =?, lines 333-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetSlot]
InventoryServer.GetSlot = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  if not A2_1 then
    L3_1 = ESlotGroup
    A2_1 = L3_1.Player
  end
  L3_1 = ESlotGroup
  L3_1 = L3_1.Player
  if A2_1 == L3_1 then
    L3_1 = _UPVALUE1_.CheckRunSolChallengeMode
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = ESlotGroup
      A2_1 = L3_1.SOLChallenge
    end
  end
  L3_1 = A0_1._allItemSlots
  L3_1 = L3_1[A2_1]
  if not L3_1 then
    L4_1 = {}
    L3_1 = L4_1
    L4_1 = A0_1._allItemSlots
    L4_1[A2_1] = L3_1
  end
  L4_1 = L3_1[A1_1]
  if not L4_1 then
    L5_1 = _UPVALUE2_.GetSlotConfigByType
    L6_1 = A1_1
    L5_1 = L5_1(L6_1)
    if L5_1 == nil then
      L5_1 = _UPVALUE3_
      L6_1 = string
      L6_1 = L6_1.format
      L7_1 = "SlotConfig of [Slot Id: %d] not found!"
      L8_1 = A1_1
      L6_1, L7_1, L8_1 = L6_1(L7_1, L8_1)
      L5_1(L6_1, L7_1, L8_1)
      L5_1 = nil
      return L5_1
    end
    L5_1 = ItemSlot
    L6_1 = L5_1
    L5_1 = L5_1.New
    L7_1 = A1_1
    L8_1 = A2_1
    L5_1 = L5_1(L6_1, L7_1, L8_1)
    L4_1 = L5_1
    L3_1[A1_1] = L4_1
  end
  return L4_1
end

-- Original source =?, lines 362-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:RemoveSlot]
InventoryServer.RemoveSlot = function(A0_1, A1_1, A2_1)
  local L3_1
  if not A2_1 then
    L3_1 = ESlotGroup
    A2_1 = L3_1.Player
  end
  L3_1 = A0_1._allItemSlots
  L3_1 = L3_1[A2_1]
  if L3_1 then
    L3_1[A1_1] = nil
  end
end

-- Original source =?, lines 371-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CalculateAllCarryItemsWeight]
InventoryServer.CalculateAllCarryItemsWeight = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = Server
  L4_1 = L4_1.ArmedForceServer
  L5_1 = L4_1
  L4_1 = L4_1.GetCurSlotGroupId
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1 = L4_1(L5_1)
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1)
  A1_1 = L2_1
  L2_1 = {}
  L3_1 = A1_1
  L2_1[1] = L3_1
  L3_1 = Server
  L3_1 = L3_1.ArmedForceServer
  L4_1 = L3_1
  L3_1 = L3_1.CheckIsRentalStatus
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = ESlotGroup
    L3_1 = L3_1.MainRental
    if A1_1 ~= L3_1 then
      L3_1 = table
      L3_1 = L3_1.insert
      L4_1 = L2_1
      L5_1 = ESlotGroup
      L5_1 = L5_1.MainRental
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = ipairs
  L4_1 = L2_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = A0_1._curAllItemsWeight
    L8_1 = L8_1[A1_1]
    L9_1 = 0
    L10_1 = 0
    L11_1 = pairs
    L13_1 = A0_1
    L12_1 = A0_1.GetAllSlots
    L14_1 = L7_1
    L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1 = L12_1(L13_1, L14_1)
    L11_1, L12_1, L13_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1)
    for L14_1, L15_1 in L11_1, L12_1, L13_1 do
      L16_1 = table
      L16_1 = L16_1.contains
      L17_1 = CalculateWeightSlotTypes
      L18_1 = L14_1
      L16_1 = L16_1(L17_1, L18_1)
      if L16_1 then
        L17_1 = L15_1
        L16_1 = L15_1.GetEquipItem
        L16_1 = L16_1(L17_1)
        if L16_1 then
          L17_1 = L16_1.itemMainType
          L18_1 = EItemType
          L18_1 = L18_1.Hero
          if L17_1 ~= L18_1 then
            L17_1 = L16_1.weight
            L9_1 = L9_1 + L17_1
          end
        end
      else
        L16_1 = table
        L16_1 = L16_1.contains
        L17_1 = AllContainerSlots
        L18_1 = L14_1
        L16_1 = L16_1(L17_1, L18_1)
        if L16_1 then
          L17_1 = L15_1
          L16_1 = L15_1.GetItems
          L16_1 = L16_1(L17_1)
          if L16_1 then
            L17_1 = pairs
            L18_1 = L16_1
            L17_1, L18_1, L19_1 = L17_1(L18_1)
            for L20_1, L21_1 in L17_1, L18_1, L19_1 do
              L22_1 = L21_1.itemMainType
              L23_1 = EItemType
              L23_1 = L23_1.Hero
              if L22_1 ~= L23_1 then
                L22_1 = L21_1.weight
                L10_1 = L10_1 + L22_1
              end
            end
          end
        end
      end
    end
    L11_1 = ESlotGroup
    L11_1 = L11_1.MainRental
    if L7_1 == L11_1 then
      L11_1 = {}
      L12_1 = ESlotType
      L12_1 = L12_1.SafeBox
      L13_1 = ESlotType
      L13_1 = L13_1.KeyChain
      L11_1[1] = L12_1
      L11_1[2] = L13_1
      L12_1 = ipairs
      L13_1 = L11_1
      L12_1, L13_1, L14_1 = L12_1(L13_1)
      for L15_1, L16_1 in L12_1, L13_1, L14_1 do
        L18_1 = A0_1
        L17_1 = A0_1.GetSlot
        L19_1 = L16_1
        L20_1 = ESlotGroup
        L20_1 = L20_1.Player
        L17_1 = L17_1(L18_1, L19_1, L20_1)
        if L17_1 then
          L19_1 = L17_1
          L18_1 = L17_1.GetEquipItem
          L18_1 = L18_1(L19_1)
          if L18_1 then
            L19_1 = L18_1.itemMainType
            L20_1 = EItemType
            L20_1 = L20_1.Hero
            if L19_1 ~= L20_1 then
              L19_1 = L18_1.weight
              L9_1 = L9_1 + L19_1
            end
          end
          L20_1 = L17_1
          L19_1 = L17_1.GetContainerSlot
          L19_1 = L19_1(L20_1)
          if L19_1 then
            L21_1 = L19_1
            L20_1 = L19_1.GetItems
            L20_1 = L20_1(L21_1)
            if L20_1 then
              L21_1 = pairs
              L22_1 = L20_1
              L21_1, L22_1, L23_1 = L21_1(L22_1)
              for L24_1, L25_1 in L21_1, L22_1, L23_1 do
                L26_1 = L25_1.itemMainType
                L27_1 = EItemType
                L27_1 = L27_1.Hero
                if L26_1 ~= L27_1 then
                  L26_1 = L25_1.weight
                  L10_1 = L10_1 + L26_1
                end
              end
            end
          end
        end
      end
    end
    L9_1 = L9_1 + L10_1
    L11_1 = A0_1._curAllItemsWeight
    L11_1[L7_1] = L9_1
    L11_1 = A0_1._curContainerItemsWeight
    L11_1[L7_1] = L10_1
    L11_1 = A0_1._curAllItemsWeight
    L11_1 = L11_1[L7_1]
    if L8_1 ~= L11_1 then
      L11_1 = A0_1.Events
      L11_1 = L11_1.evtAllCarryItemsWeightChanged
      L12_1 = L11_1
      L11_1 = L11_1.Invoke
      L13_1 = L7_1
      L14_1 = L9_1
      L15_1 = L10_1
      L11_1(L12_1, L13_1, L14_1, L15_1)
    end
    L11_1 = _UPVALUE1_
    L12_1 = "CalculateAllCarryItemsWeight  finished==>calculateGroupId:"
    L13_1 = L7_1
    L14_1 = " AllWeight:"
    L15_1 = A0_1._curAllItemsWeight
    L15_1 = L15_1[L7_1]
    L11_1(L12_1, L13_1, L14_1, L15_1)
  end
end

-- Original source =?, lines 450-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CalculateLootingAllCarryItemsWeight]
InventoryServer.CalculateLootingAllCarryItemsWeight = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = ESlotGroup
    L2_1 = L2_1.Player
    L3_1 = A0_1._curAllItemsWeight
    L3_1 = L3_1[L2_1]
    if not L3_1 then
      L3_1 = 0
    end
    L5_1 = A0_1
    L4_1 = A0_1.GetAllCarryItemsWeight
    L4_1 = L4_1(L5_1)
    L5_1 = A0_1._curAllItemsWeight
    L5_1[L2_1] = L4_1
    if L3_1 ~= 0 then
      L5_1 = A0_1._curAllItemsWeight
      L5_1 = L5_1[L2_1]
      if L3_1 ~= L5_1 then
        L6_1 = A0_1
        L5_1 = A0_1.CheckLoadState
        L7_1 = L4_1
        L5_1(L6_1, L7_1)
        L5_1 = A0_1.Events
        L5_1 = L5_1.evtAllCarryItemsWeightChanged
        L6_1 = L5_1
        L5_1 = L5_1.Invoke
        L7_1 = L2_1
        L8_1 = L4_1
        L9_1 = 1
        L5_1(L6_1, L7_1, L8_1, L9_1)
      end
    end
    L5_1 = _UPVALUE1_
    L6_1 = "CalculateLootingAllCarryItemsWeight  finished==>groupId:"
    L7_1 = L2_1
    L8_1 = " AllWeight:"
    L9_1 = L4_1
    L5_1(L6_1, L7_1, L8_1, L9_1)
  end
end

-- Original source =?, lines 464-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckLoadState]
InventoryServer.CheckLoadState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = Server
    L1_2 = L1_2.HeroServer
    L2_2 = L1_2
    L1_2 = L1_2.GetRoleLoad
    L1_2, L2_2 = L1_2(L2_2)
    L3_2 = ELoadState
    L3_2 = L3_2.Normal
    if A0_2 > L2_2 then
      L4_2 = ELoadState
      L3_2 = L4_2.SuperOverLoad
    elseif A0_2 > L1_2 then
      L4_2 = ELoadState
      L3_2 = L4_2.OverLoad
    end
    return L3_2
  end

  L3_1 = A0_1._loadState
  L4_1 = L2_1
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  A0_1._loadState = L4_1
  L4_1 = A0_1._loadState
  L5_1 = ELoadState
  L5_1 = L5_1.Normal
  if L4_1 ~= L5_1 then
    L4_1 = A0_1._loadState
    if L3_1 < L4_1 then
      L4_1 = LuaGlobalEvents
      L4_1 = L4_1.evtServerShowTip
      L5_1 = L4_1
      L4_1 = L4_1.Invoke
      L6_1 = A0_1._loadState
      L7_1 = ELoadState
      L7_1 = L7_1.OverLoad
      if L6_1 == L7_1 then
        L6_1 = ServerTipCode
        L6_1 = L6_1.OverLoadTips
        if L6_1 then
          goto lbl_29
        end
      end
      L6_1 = ServerTipCode
      L6_1 = L6_1.SuperOverLoadTips
      ::lbl_29::
      L4_1(L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 484-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetAllCarryItemsWeight]
InventoryServer.GetAllCarryItemsWeight = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L3_1 = _UPVALUE1_.bInSettlement
    if not L3_1 then
      goto lbl_21
    end
  end
  if not A1_1 then
    L3_1 = ESlotGroup
    A1_1 = L3_1.Player
  end
  L3_1 = A0_1._curAllItemsWeight
  L3_1 = L3_1[A1_1]
  if not L3_1 then
    L3_1 = 0
  end
  do return L3_1 end
  goto lbl_34
  ::lbl_21::
  L3_1 = 0
  L4_1 = Facade
  L4_1 = L4_1.GameFlowManager
  L5_1 = L4_1
  L4_1 = L4_1.GetCharacter
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L6_1 = L4_1
    L5_1 = L4_1.GetCurrentRoleLoadValue
    L5_1 = L5_1(L6_1)
    L3_1 = L5_1 or L3_1
    if not L5_1 then
      L3_1 = 0
    end
  end
  do return L3_1 end
  ::lbl_34::
end

-- Original source =?, lines 504-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetContainerCarryItemsWeight]
InventoryServer.GetContainerCarryItemsWeight = function(A0_1, A1_1)
  local L2_1
  if not A1_1 then
    L2_1 = ESlotGroup
    A1_1 = L2_1.Player
  end
  L2_1 = A0_1._curContainerItemsWeight
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L2_1 = 0
  end
  return L2_1
end

-- Original source =?, lines 512-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CreateNewItem]
InventoryServer.CreateNewItem = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L4_1 = ItemBase
  L5_1 = L4_1
  L4_1 = L4_1.New
  L6_1 = A1_1.id
  L7_1 = A1_1.num
  L8_1 = A1_1.gid
  L9_1 = nil
  L10_1 = nil
  L11_1 = A3_1
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L6_1 = L4_1
  L5_1 = L4_1.SetRawPropInfo
  L7_1 = A1_1
  L5_1(L6_1, L7_1)
  L6_1 = L4_1
  L5_1 = L4_1.AddToSlot
  L7_1 = A2_1
  L8_1 = false
  L5_1(L6_1, L7_1, L8_1)
  L6_1 = A2_1
  L5_1 = A2_1.SetItemPosFromPb
  L7_1 = L4_1
  L8_1 = A1_1.loc
  L5_1(L6_1, L7_1, L8_1)
  L6_1 = A0_1
  L5_1 = A0_1.AddItemToList
  L7_1 = L4_1
  L8_1 = A2_1
  L5_1(L6_1, L7_1, L8_1)
  return L4_1
end

-- Original source =?, lines 526-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:AddItemToList].<upvalue:(*no name)>
InventoryServer.AddItemToList = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = ipairs
  L3_1 = A1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = A0_1.instanceId
    L8_1 = L6_1.instanceId
    if L7_1 == L8_1 then
      L7_1 = true
      return L7_1
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 536-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:AddItemToList]
InventoryServer.AddItemToList__L536_555 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = A2_1
  L3_1 = A2_1.GetSlotGroup
  L3_1 = L3_1(L4_1)
  L4_1 = A0_1.Items
  L4_1 = L4_1[L3_1]
  if not L4_1 then
    L4_1 = A0_1.Items
    L5_1 = {}
    L4_1[L3_1] = L5_1
  end
  L4_1 = A0_1.Items
  L4_1 = L4_1[L3_1]
  L5_1 = A1_1.id
  L5_1 = L4_1[L5_1]
  if not L5_1 then
    L5_1 = A1_1.id
    L6_1 = {}
    L4_1[L5_1] = L6_1
  end
  L5_1 = _ENV
  L6_1 = A1_1
  L7_1 = A1_1.id
  L7_1 = L4_1[L7_1]
  L5_1 = L5_1(L6_1, L7_1)
  if not L5_1 then
    L5_1 = _UPVALUE1_.table
    L5_1 = L5_1.insert
    L6_1 = A1_1.id
    L6_1 = L4_1[L6_1]
    L7_1 = A1_1
    L5_1(L6_1, L7_1)
  end
  L5_1 = A0_1._mapGid2Items
  L5_1 = L5_1[L3_1]
  if not L5_1 then
    L5_1 = A0_1._mapGid2Items
    L6_1 = _UPVALUE1_.setmetatable
    L7_1 = {}
    L8_1 = {}
    L8_1.__mode = "kv"
    L6_1 = L6_1(L7_1, L8_1)
    L5_1[L3_1] = L6_1
  end
  L5_1 = A0_1._mapGid2Items
  L5_1 = L5_1[L3_1]
  L6_1 = A1_1.instanceId
  L5_1[L6_1] = A1_1
end

-- Original source =?, lines 557-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:RemoveItemFromList]
InventoryServer.RemoveItemFromList = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = ESlotGroup
  L5_1 = L5_1.Player
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = A0_1.Items
  L4_1 = L4_1[L3_1]
  if not L4_1 then
    return
  end
  L5_1 = A0_1._mapGid2Items
  L5_1 = L5_1[L3_1]
  if L5_1 then
    L6_1 = L5_1[A1_1]
    L5_1[A1_1] = nil
    if L6_1 then
      L7_1 = L6_1.id
      L8_1 = L4_1[L7_1]
      L9_1 = 0
      if L8_1 then
        L10_1 = pairs
        L11_1 = L8_1
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L15_1 = L14_1.gid
          if L15_1 == A1_1 then
            L9_1 = L13_1
            break
          end
        end
        if 0 < L9_1 then
          L10_1 = #L8_1
          if L9_1 <= L10_1 then
            L10_1 = table
            L10_1 = L10_1.remove
            L11_1 = L8_1
            L12_1 = L9_1
            L10_1(L11_1, L12_1)
          end
        end
        L10_1 = #L8_1
        if L10_1 == 0 then
          L4_1[L7_1] = nil
        end
      end
    end
  end
end

-- Original source =?, lines 594-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ClearSlotGroup]
InventoryServer.ClearSlotGroup = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1._allItemSlots
  if L2_1 then
    L2_1 = A0_1._allItemSlots
    L2_1 = L2_1[A1_1]
    if L2_1 then
      L2_1 = A0_1.Items
      L3_1 = {}
      L2_1[A1_1] = L3_1
      L2_1 = A0_1._mapGid2Items
      L3_1 = {}
      L2_1[A1_1] = L3_1
      L2_1 = A0_1._allItemSlots
      L3_1 = {}
      L2_1[A1_1] = L3_1
      L2_1 = _ENV
      L3_1 = "clear slot group success"
      L2_1(L3_1)
  end
  else
    L2_1 = _ENV
    L3_1 = "clear slot group fail, GroupId:"
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 607-640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoRepairItem]
InventoryServer.DoRepairItem = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = LuaGlobalEvents
      L1_2 = L1_2.evtServerShowTip
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = string
      L3_2 = L3_2.format
      L4_2 = ServerTipCode
      L4_2 = L4_2.RepairSuccess
      L3_2, L4_2 = L3_2(L4_2)
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.ProcessPbDataChange
      L3_2 = A0_2.deposit_change
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtItemRepaireSuccess
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = _UPVALUE2_
      L1_2(L2_2, L3_2)
      L1_2 = Facade
      L1_2 = L1_2.SoundManager
      L2_2 = L1_2
      L1_2 = L1_2.PlayUIAudioEvent
      L3_2 = DFMAudioRes
      L3_2 = L3_2.UIWHRepairSuccess
      L1_2(L2_2, L3_2)
      L1_2 = _UPVALUE3_
      if L1_2 then
        L1_2 = _UPVALUE3_
        L1_2()
      end
    else
      L1_2 = Facade
      L1_2 = L1_2.SoundManager
      L2_2 = L1_2
      L1_2 = L1_2.PlayUIAudioEvent
      L3_2 = DFMAudioRes
      L3_2 = L3_2.UIWHRepairError
      L1_2(L2_2, L3_2)
    end
  end

  L5_1 = nil
  L6_1 = _UPVALUE1_.CheckRunSolChallengeMode
  L6_1 = L6_1()
  if L6_1 then
    L6_1 = pb
    L6_1 = L6_1.CSRollDepositRepairReq
    L7_1 = L6_1
    L6_1 = L6_1.New
    L6_1 = L6_1(L7_1)
    L5_1 = L6_1
  else
    L6_1 = pb
    L6_1 = L6_1.CSDepositRepairReq
    L7_1 = L6_1
    L6_1 = L6_1.New
    L6_1 = L6_1(L7_1)
    L5_1 = L6_1
  end
  L6_1 = A1_1.id
  L5_1.prop_id = L6_1
  L6_1 = A1_1.instanceId
  L5_1.prop_gid = L6_1
  if A2_1 == 1 then
    L6_1 = DepositRepairType
    L6_1 = L6_1.RepairTypeBasic
    L5_1.repair_type = L6_1
  elseif A2_1 == 2 then
    L6_1 = DepositRepairType
    L6_1 = L6_1.RepairTypeInterMediate
    L5_1.repair_type = L6_1
  else
    L6_1 = DepositRepairType
    L6_1 = L6_1.RepairTypeAdvanced
    L5_1.repair_type = L6_1
  end
  L7_1 = L5_1
  L6_1 = L5_1.Request
  L8_1 = L4_1
  L6_1(L7_1, L8_1)
end

-- Original source =?, lines 642-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoSwitchAutoSortMode]
InventoryServer.DoSwitchAutoSortMode = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = CreateCallBack

  function L3_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A1_2.result
    if L2_2 == 0 then
      L3_2 = A0_2
      L2_2 = A0_2._LocalSetAutoSort
      L4_2 = A1_2.auto_sort
      L2_2(L3_2, L4_2)
    end
  end

  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = pb
  L3_1 = L3_1.CSDepositSwitchReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L3_1.auto_sort = A1_1
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 655-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoMovePerk]
InventoryServer.DoMovePerk = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1)
  local L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  if 0 < A4_1 then
    if 0 < A3_1 then
      L9_1 = A0_1
      L8_1 = A0_1.DoSwapPerk
      L10_1 = A3_1
      L11_1 = A4_1
      L8_1(L9_1, L10_1, L11_1)
    else
      L9_1 = A0_1
      L8_1 = A0_1.DoEquipPerk
      L10_1 = A1_1
      L11_1 = A4_1
      L8_1(L9_1, L10_1, L11_1)
    end
  else
    L9_1 = A0_1
    L8_1 = A0_1.DoUnequipPerk
    L10_1 = A3_1
    L11_1 = A5_1
    L12_1 = A6_1
    L13_1 = A7_1
    L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
  end
end

-- Original source =?, lines 672-689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoEquipPerk]
InventoryServer.DoEquipPerk = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.ProcessPbDataChange
      L3_2 = A0_2.changes
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
    else
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSWAssemblyPerkEquipReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.root_gid = A2_1
  L4_1.target_gid = A1_1
  L6_1 = A0_1
  L5_1 = A0_1.GetItemByGid
  L7_1 = A2_1
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = L5_1.id
  L4_1.root_id = L6_1
  L6_1 = _UPVALUE1_.GetPerkIdByGid
  L7_1 = A1_1
  L6_1 = L6_1(L7_1)
  L4_1.target_id = L6_1
  L7_1 = L4_1
  L6_1 = L4_1.Request
  L8_1 = L3_1
  L6_1(L7_1, L8_1)
end

-- Original source =?, lines 692-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoUnequipPerk]
InventoryServer.DoUnequipPerk = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

  function L5_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.ProcessPbDataChange
      L3_2 = A0_2.changes
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
    else
    end
  end

  L6_1 = pb
  L6_1 = L6_1.CSWAssemblyPerkUnEquipReq
  L7_1 = L6_1
  L6_1 = L6_1.New
  L6_1 = L6_1(L7_1)
  L6_1.root_gid = A1_1
  L8_1 = A0_1
  L7_1 = A0_1.GetItemByGid
  L9_1 = A1_1
  L7_1 = L7_1(L8_1, L9_1)
  L8_1 = L7_1.id
  L6_1.root_id = L8_1
  L8_1 = A2_1.SlotType
  L6_1.pos = L8_1
  if A3_1 < 0 or A4_1 < 0 then
    L6_1.space_id = 0
  else
    L6_1.space_id = 1
  end
  L6_1.x = A3_1
  L6_1.y = A4_1
  L9_1 = L6_1
  L8_1 = L6_1.Request
  L10_1 = L5_1
  L8_1(L9_1, L10_1)
end

-- Original source =?, lines 718-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoSwapPerk]
InventoryServer.DoSwapPerk = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.ProcessPbDataChange
      L3_2 = A0_2.changes
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
    else
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSWAssemblyPerkSwapReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.root_gun_gid = A1_1
  L4_1.target_gun_gid = A2_1
  L6_1 = A0_1
  L5_1 = A0_1.GetItemByGid
  L7_1 = A1_1
  L5_1 = L5_1(L6_1, L7_1)
  L7_1 = A0_1
  L6_1 = A0_1.GetItemByGid
  L8_1 = A2_1
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = L5_1.id
  L4_1.root_gun_id = L7_1
  L7_1 = L6_1.id
  L4_1.target_gun_id = L7_1
  L8_1 = L4_1
  L7_1 = L4_1.Request
  L9_1 = L3_1
  L7_1(L8_1, L9_1)
end

-- Original source =?, lines 742-810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoUseMultiItems]
InventoryServer.DoUseMultiItems = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L6_1 = ensure
  L7_1 = #A1_1
  L8_1 = #A2_1
  L7_1 = L7_1 == L8_1
  L8_1 = "InventoryServer:DoUseMultiItems 道具和数量不匹配。"
  L6_1(L7_1, L8_1)
  L6_1 = #A1_1
  if L6_1 == 0 then
    L6_1 = false
    return L6_1
  end
  L6_1 = A1_1[1]
  L7_1 = L6_1.InSlot
  L8_1 = L7_1
  L7_1 = L7_1.GetSlotGroup
  L7_1 = L7_1(L8_1)
  L8_1 = ESlotGroup
  L8_1 = L8_1.MPApply
  if L7_1 == L8_1 then
    L8_1 = A0_1
    L7_1 = A0_1.DoUseMultiMPItems
    L9_1 = A1_1
    L10_1 = A2_1
    L11_1 = A3_1
    L12_1 = A4_1
    L13_1 = A5_1
    return L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  end

  function L7_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
    L1_2 = A0_2.result
    L1_2 = L1_2 == 0
    if L1_2 then
      L2_2 = A0_1
      L3_2 = L2_2
      L2_2 = L2_2.ProcessPbDataChange
      L4_2 = A0_2.changes
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
    end
    L2_2 = _UPVALUE1_
    L2_2 = #L2_2
    if 0 < L2_2 then
      L2_2 = _UPVALUE1_[1]
      L3_2 = L2_2.id
      A0_1._lastUseItemId = L3_2
      L4_2 = L2_2
      L3_2 = L2_2.GetFeatureType
      L3_2 = L3_2(L4_2)
      L4_2 = EFeatureType
      L4_2 = L4_2.KeyBoxUnlockItem
      if L3_2 == L4_2 then
        if L1_2 then
          L4_2 = 0
          L5_2 = ipairs
          L6_2 = _UPVALUE1_
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L11_2 = L9_2
            L10_2 = L9_2.GetFeature
            L12_2 = EFeatureType
            L12_2 = L12_2.KeyBoxUnlockItem
            L10_2 = L10_2(L11_2, L12_2)
            if L10_2 then
              L11_2 = L10_2.unlockSlotNum
              L4_2 = L4_2 + L11_2
            end
          end
          L5_2 = LuaGlobalEvents
          L5_2 = L5_2.evtServerShowTip
          L6_2 = L5_2
          L5_2 = L5_2.Invoke
          L7_2 = StringUtil
          L7_2 = L7_2.PluralTextFormat
          L8_2 = ServerTipCode
          L8_2 = L8_2.UnlockKeySpaceSuccess
          L9_2 = {}
          L9_2.SlotNum = L4_2
          L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2, L9_2)
          L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
        else
          L4_2 = A0_2.result
          L5_2 = Err
          L5_2 = L5_2.DepositPropSpaceCantUnlock
          if L4_2 == L5_2 then
            L4_2 = LuaGlobalEvents
            L4_2 = L4_2.evtServerShowTip
            L5_2 = L4_2
            L4_2 = L4_2.Invoke
            L6_2 = ServerTipCode
            L6_2 = L6_2.UnlockKeySpaceFail_LvlNotMatch
            L4_2(L5_2, L6_2)
          else
            L4_2 = LuaGlobalEvents
            L4_2 = L4_2.evtServerShowTip
            L5_2 = L4_2
            L4_2 = L4_2.Invoke
            L6_2 = ServerTipCode
            L6_2 = L6_2.UnlockKeySpaceFail_Common
            L4_2(L5_2, L6_2)
          end
        end
      end
    end
    L2_2 = A0_1.Events
    L2_2 = L2_2.evtItemUseRes
    L3_2 = L2_2
    L2_2 = L2_2.Invoke
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
    L2_2 = _UPVALUE3_
    if L2_2 then
      L2_2 = _UPVALUE3_
      L3_2 = A0_2
      L2_2(L3_2)
    end
  end

  L8_1 = pb
  L8_1 = L8_1.CSDepositUsePropReq
  L9_1 = L8_1
  L8_1 = L8_1.New
  L8_1 = L8_1(L9_1)
  L9_1 = {}
  L8_1.cmds = L9_1
  L9_1 = ipairs
  L10_1 = A1_1
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = pb
    L14_1 = L14_1.UsePropCmd
    L15_1 = L14_1
    L14_1 = L14_1.New
    L14_1 = L14_1(L15_1)
    L15_1 = L13_1.id
    L14_1.prop_id = L15_1
    L15_1 = L13_1.gid
    L14_1.prop_gid = L15_1
    L15_1 = A2_1[L12_1]
    L14_1.num = L15_1
    L15_1 = A3_1[L12_1]
    L14_1.target_id = L15_1
    L15_1 = A4_1[L12_1]
    L14_1.target_gid = L15_1
    L15_1 = table
    L15_1 = L15_1.insert
    L16_1 = L8_1.cmds
    L17_1 = L14_1
    L15_1(L16_1, L17_1)
  end
  L10_1 = L8_1
  L9_1 = L8_1.Request
  L11_1 = L7_1
  L9_1(L10_1, L11_1)
  L9_1 = true
  return L9_1
end

-- Original source =?, lines 814-818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoUseItem]
InventoryServer.DoUseItem = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L6_1 = setdefault
  L7_1 = A2_1
  L8_1 = A1_1.num
  L6_1 = L6_1(L7_1, L8_1)
  A2_1 = L6_1
  L7_1 = A0_1
  L6_1 = A0_1.DoUseMultiItems
  L8_1 = {}
  L9_1 = A1_1
  L8_1[1] = L9_1
  L9_1 = {}
  L10_1 = A2_1
  L9_1[1] = L10_1
  L10_1 = {}
  L11_1 = A3_1
  L10_1[1] = L11_1
  L11_1 = {}
  L12_1 = A4_1
  L11_1[1] = L12_1
  L12_1 = A5_1
  return L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
end

-- Original source =?, lines 820-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoUseItemsById]
InventoryServer.DoUseItemsById = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L4_1 = Server
  L4_1 = L4_1.InventoryServer
  L5_1 = L4_1
  L4_1 = L4_1.GetItemsById
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = {}
  L6_1 = {}
  L7_1 = ipairs
  L8_1 = L4_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    if A2_1 <= 0 then
      break
    end
    L12_1 = table
    L12_1 = L12_1.insert
    L13_1 = L5_1
    L14_1 = L11_1
    L12_1(L13_1, L14_1)
    L12_1 = math
    L12_1 = L12_1.min
    L13_1 = A2_1
    L14_1 = L11_1.num
    L12_1 = L12_1(L13_1, L14_1)
    L13_1 = table
    L13_1 = L13_1.insert
    L14_1 = L6_1
    L15_1 = L12_1
    L13_1(L14_1, L15_1)
    A2_1 = A2_1 - L12_1
  end
  L8_1 = A0_1
  L7_1 = A0_1.DoUseMultiItems
  L9_1 = L5_1
  L10_1 = L6_1
  L11_1 = nil
  L12_1 = nil
  L13_1 = A3_1
  return L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
end

-- Original source =?, lines 839-841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetLastUseItemId]
InventoryServer.GetLastUseItemId = function(A0_1)
  local L1_1
  L1_1 = A0_1._lastUseItemId
  return L1_1
end

-- Original source =?, lines 845-911.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DoLevelUpExtItem]
InventoryServer.DoLevelUpExtItem = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L2_1 = pb
  L2_1 = L2_1.CSDepositUpgradeExtensionBoxReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = A1_1.gid
  L2_1.prop_gid = L3_1
  L3_1 = {}
  L2_1.materal_prop_list = L3_1
  L3_1 = _UPVALUE1_.GetExtItemLevelUpMaterialList
  L4_1 = A1_1.id
  L3_1 = L3_1(L4_1)
  L4_1 = pairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    if 0 < L7_1 and 0 < L8_1 then
      L9_1 = A1_1.id
      if L7_1 == L9_1 then
        L9_1 = pb
        L9_1 = L9_1.PropInfo
        L10_1 = L9_1
        L9_1 = L9_1.New
        L9_1 = L9_1(L10_1)
        L10_1 = A1_1.id
        L9_1.id = L10_1
        L10_1 = A1_1.gid
        L9_1.gid = L10_1
        L10_1 = table
        L10_1 = L10_1.insert
        L11_1 = L2_1.materal_prop_list
        L12_1 = L9_1
        L10_1(L11_1, L12_1)
      else
        L10_1 = A0_1
        L9_1 = A0_1.GetItemsById
        L11_1 = L7_1
        L9_1 = L9_1(L10_1, L11_1)
        L10_1 = ipairs
        L11_1 = L9_1
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          if 0 < L8_1 then
            L15_1 = pb
            L15_1 = L15_1.PropInfo
            L16_1 = L15_1
            L15_1 = L15_1.New
            L15_1 = L15_1(L16_1)
            L16_1 = L14_1.id
            L15_1.id = L16_1
            L16_1 = L14_1.gid
            L15_1.gid = L16_1
            L16_1 = L14_1.num
            if L8_1 > L16_1 then
              L16_1 = L14_1.num
              L15_1.num = L16_1
              L16_1 = L14_1.num
              L8_1 = L8_1 - L16_1
            else
              L15_1.num = L8_1
              L8_1 = 0
            end
            L16_1 = table
            L16_1 = L16_1.insert
            L17_1 = L2_1.materal_prop_list
            L18_1 = L15_1
            L16_1(L17_1, L18_1)
          end
        end
        if 0 < L8_1 then
          L10_1 = LuaGlobalEvents
          L10_1 = L10_1.evtServerShowTip
          L11_1 = L10_1
          L10_1 = L10_1.Invoke
          L12_1 = ServerTipCode
          L12_1 = L12_1.LevelUpExtItemFail_MaterialNotEnough
          L10_1(L11_1, L12_1)
          L10_1 = false
          return L10_1
        else
        end
      end
    end
  end

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.ProcessPbDataChange
      L3_2 = A0_2.changes
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = _UPVALUE1_.GetExtentionBoxDescRowById
      L2_2 = _UPVALUE2_.id
      L1_2 = L1_2(L2_2)
      L2_2 = L1_2.NextLvItemID
      L3_2 = _UPVALUE1_.GetItemConfigById
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      L4_2 = string
      L4_2 = L4_2.format
      L5_2 = ServerTipCode
      L5_2 = L5_2.LevelUpExtItemSuccess
      L6_2 = L3_2.Name
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = LuaGlobalEvents
      L5_2 = L5_2.evtServerShowTip
      L6_2 = L5_2
      L5_2 = L5_2.Invoke
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      L5_2 = A0_1.Events
      L5_2 = L5_2.evtExtItemUpgraded
      L6_2 = L5_2
      L5_2 = L5_2.Invoke
      L7_2 = A0_2
      L5_2(L6_2, L7_2)
    else
    end
  end

  L6_1 = L2_1
  L5_1 = L2_1.Request
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
  L5_1 = true
  return L5_1
end

-- Original source =?, lines 913-942.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckExtItemCanLevelUp]
InventoryServer.CheckExtItemCanLevelUp = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = GetExtItemLevelUpMaterialList
  L3_1 = A1_1.id
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.table
  L3_1 = L3_1.isempty
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE1_.pairs
  L4_1 = L2_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L9_1 = A0_1
    L8_1 = A0_1.GetItemsById
    L10_1 = L6_1
    L8_1 = L8_1(L9_1, L10_1)
    L9_1 = _UPVALUE1_.ipairs
    L10_1 = L8_1
    L9_1, L10_1, L11_1 = L9_1(L10_1)
    for L12_1, L13_1 in L9_1, L10_1, L11_1 do
      if 0 < L7_1 then
        L14_1 = L13_1.num
        if L7_1 > L14_1 then
          L14_1 = L13_1.num
          L7_1 = L7_1 - L14_1
        else
          L7_1 = 0
        end
      end
    end
    if 0 < L7_1 then
      L9_1 = false
      return L9_1
    else
    end
  end
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 944-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetAutoSort]
InventoryServer.GetAutoSort = function(A0_1)
  local L1_1
  L1_1 = A0_1._bAutoSort
  return L1_1
end

-- Original source =?, lines 948-953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckWeaponBothEquipped]
InventoryServer.CheckWeaponBothEquipped = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = ESlotGroup
  L4_1 = L4_1.Player
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L3_1 = A0_1
  L2_1 = A0_1.GetSlot
  L4_1 = ESlotType
  L4_1 = L4_1.MainWeaponLeft
  L5_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.GetSlot
  L5_1 = ESlotType
  L5_1 = L5_1.MainWeaponRight
  L6_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L5_1 = L2_1
  L4_1 = L2_1.GetEquipItem
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L5_1 = L3_1
    L4_1 = L3_1.GetEquipItem
    L4_1 = L4_1(L5_1)
  end
  return L4_1
end

-- Original source =?, lines 958-984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetItemsIterator]
InventoryServer.GetItemsIterator = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = ESlotGroup
  L4_1 = L4_1.Player
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = A0_1.Items
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L2_1 = {}
  end
  L3_1 = nil
  L4_1 = 0
  L5_1 = nil
  L6_1 = nil

  function L7_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = nil
    while L0_2 == nil do
      L1_2 = _UPVALUE0_
      if L1_2 ~= nil then
        L1_2 = next
        L2_2 = _UPVALUE0_
        L3_2 = _UPVALUE1_
        L1_2, L2_2 = L1_2(L2_2, L3_2)
        L0_2 = L2_2
        _UPVALUE1_ = L1_2
      end
      L1_2 = _UPVALUE1_
      if L1_2 == nil then
        L1_2 = next
        L2_2 = _UPVALUE4_
        L3_2 = _UPVALUE3_
        L1_2, L2_2 = L1_2(L2_2, L3_2)
        _UPVALUE0_ = L2_2
        _UPVALUE3_ = L1_2
        L1_2 = _UPVALUE3_
        if L1_2 == nil then
          return
        end
      end
    end
    L1_2 = _UPVALUE5_
    L1_2 = L1_2 + 1
    _UPVALUE5_ = L1_2
    L1_2 = _UPVALUE5_
    L2_2 = L0_2
    return L1_2, L2_2
  end

  return L7_1
end

-- Original source =?, lines 989-998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetItemsByCondition]
InventoryServer.GetItemsByCondition = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = {}
  L5_1 = A0_1
  L4_1 = A0_1.GetItemsIterator
  L6_1 = A2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = A1_1
    L10_1 = L8_1
    L9_1 = L9_1(L10_1)
    if L9_1 then
      L9_1 = table
      L9_1 = L9_1.insert
      L10_1 = L3_1
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
    end
  end
  return L3_1
end

-- Original source =?, lines 1000-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ContainsItemID]
InventoryServer.ContainsItemID = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L4_1 = A0_1
  L3_1 = A0_1.GetItemNumById
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = 0 < L3_1
  return L4_1
end

-- Original source =?, lines 1006-1018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetItemsById]
InventoryServer.GetItemsById = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = ESlotGroup
  L5_1 = L5_1.Player
  L3_1 = L3_1(L4_1, L5_1)
  A2_1 = L3_1
  L3_1 = A0_1.Items
  L3_1 = L3_1[A2_1]
  if L3_1 then
    L4_1 = L3_1[A1_1]
    if L4_1 then
      return L4_1
    end
  end
  L4_1 = table
  L4_1 = L4_1.clear
  L5_1 = _UPVALUE1_
  L4_1(L5_1)
  L4_1 = _UPVALUE1_
  return L4_1
end

-- Original source =?, lines 1020-1025.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetItemFromID]
InventoryServer.GetItemFromID = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1
  L4_1 = setdefault
  L5_1 = A3_1
  L6_1 = 1
  L4_1 = L4_1(L5_1, L6_1)
  A3_1 = L4_1
  L5_1 = A0_1
  L4_1 = A0_1.GetItemsById
  L6_1 = A1_1
  L7_1 = A2_1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = L4_1[A3_1]
  return L5_1
end

-- Original source =?, lines 1028-1035.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetItemNumById]
InventoryServer.GetItemNumById = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L4_1 = A0_1
  L3_1 = A0_1.GetItemsById
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = 0
  L5_1 = pairs
  L6_1 = L3_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1.num
    L4_1 = L4_1 + L10_1
  end
  return L4_1
end

-- Original source =?, lines 1039-1046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetItemNumByCondition]
InventoryServer.GetItemNumByCondition = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = A0_1
  L2_1 = A0_1.GetItemsByCondition
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = 0
  L4_1 = pairs
  L5_1 = L2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.num
    L3_1 = L3_1 + L9_1
  end
  return L3_1
end

-- Original source =?, lines 1050-1061.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetItemByGid]
InventoryServer.GetItemByGid = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = ESlotGroup
  L5_1 = L5_1.Player
  L3_1 = L3_1(L4_1, L5_1)
  A2_1 = L3_1
  L3_1 = ESlotGroup
  L3_1 = L3_1.Player
  if A2_1 == L3_1 then
    L3_1 = _UPVALUE1_.CheckRunSolChallengeMode
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = ESlotGroup
      A2_1 = L3_1.SOLChallenge
    end
  end
  if not A1_1 then
    return
  end
  if A2_1 then
    L3_1 = A0_1._mapGid2Items
    L3_1 = L3_1[A2_1]
    if L3_1 then
      L3_1 = A0_1._mapGid2Items
      L3_1 = L3_1[A2_1]
      L3_1 = L3_1[A1_1]
      return L3_1
    end
  end
end

-- Original source =?, lines 1063-1074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:FindItemByGid]
InventoryServer.FindItemByGid = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = false
  L3_1 = L3_1(L4_1, L5_1)
  A2_1 = L3_1
  L3_1 = pairs
  L4_1 = A0_1._mapGid2Items
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    if A2_1 then
      L8_1 = ESlotGroup
      L8_1 = L8_1.Player
      if L6_1 == L8_1 then
        goto lbl_28
      end
    end
    L8_1 = pairs
    L9_1 = L7_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      if A1_1 == L11_1 then
        L13_1 = A0_1._mapGid2Items
        L13_1 = L13_1[L6_1]
        L13_1 = L13_1[L11_1]
        return L13_1
      end
    end
    ::lbl_28::
  end
end

-- Original source =?, lines 1076-1079.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetAllContainerSpaceSize]
InventoryServer.GetAllContainerSpaceSize = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GetSlot
  L3_1 = ESlotType
  L3_1 = L3_1.Application
  L1_1 = L1_1(L2_1, L3_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetRemainingSpaceSize
  return L2_1(L3_1)
end

-- Original source =?, lines 1081-1113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetAllContainerSpaceSize_Poker]
InventoryServer.GetAllContainerSpaceSize_Poker = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = ESlotType
  L3_1 = L3_1.BagSpaceContainer
  L4_1 = ESlotType
  L4_1 = L4_1.BagContainer
  L5_1 = ESlotType
  L5_1 = L5_1.ChestHangingContainer
  L6_1 = ESlotType
  L6_1 = L6_1.Pocket
  L7_1 = ESlotType
  L7_1 = L7_1.SafeBoxContainer
  L2_1[1] = L3_1
  L2_1[2] = L4_1
  L2_1[3] = L5_1
  L2_1[4] = L6_1
  L2_1[5] = L7_1
  L3_1 = 15209500001
  L4_1 = ipairs
  L5_1 = L2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L10_1 = A0_1
    L9_1 = A0_1.GetSlot
    L11_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 ~= nil then
      L11_1 = L9_1
      L10_1 = L9_1.CalNumOfItemCanPlaced
      L12_1 = L3_1
      L10_1 = L10_1(L11_1, L12_1)
      L11_1 = {}
      L12_1 = L10_1 or L12_1
      if not L10_1 then
        L12_1 = 0
      end
      L11_1.freeSpace = L12_1
      L11_1.firstFreePosId = nil
      L11_1.location = nil
      L12_1 = ESlotType
      L12_1 = L12_1.SafeBoxContainer
      if L8_1 == L12_1 then
        L12_1 = require
        L13_1 = "DFM.Business.Module.InventoryModule.InventoryLogic"
        L12_1 = L12_1(L13_1)
        if L12_1 then
          L13_1 = L12_1.CheckSafeBoxExpiredStatus
          if L13_1 then
            L13_1 = L12_1.CheckSafeBoxExpiredStatus
            L13_1 = L13_1()
            L11_1.expired = L13_1
          end
        end
      end
      L1_1[L8_1] = L11_1
    end
  end
  return L1_1
end

-- Original source =?, lines 1117-1127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetPokerListFromBox]
InventoryServer.GetPokerListFromBox = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = 15209500001
  L2_1 = 15209500054
  L4_1 = A0_1
  L3_1 = A0_1.GetItemsByCondition

  function L5_1(A0_2)
    local L1_2, L2_2
    if A0_2 then
      L1_2 = A0_2.id
      if L1_2 then
        L1_2 = A0_2.id
        L2_2 = _UPVALUE0_
        L1_2 = L1_2 >= L2_2
        return L1_2
      end
    end
    L1_2 = false
    return L1_2
  end

  L3_1 = L3_1(L4_1, L5_1)
  return L3_1
end

-- Original source =?, lines 1129-1138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetMaxStacksNumById]
InventoryServer.GetMaxStacksNumById = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Facade
  L2_1 = L2_1.TableManager
  L3_1 = L2_1
  L2_1 = L2_1.GetTable
  L4_1 = "GameItem"
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = tostring
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  L2_1 = L2_1[L3_1]
  if L2_1 then
    L3_1 = L2_1.MaxStackCount
    if L3_1 == 0 then
      L4_1 = 1
      if L4_1 then
        goto lbl_19
      end
    end
    L4_1 = L3_1
    ::lbl_19::
    return L4_1
  else
    L3_1 = _UPVALUE1_
    L4_1 = A1_1
    L3_1(L4_1)
    L3_1 = 1
    return L3_1
  end
end

-- Original source =?, lines 1143-1153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CalMaxNumOfItemCanPlace]
InventoryServer.CalMaxNumOfItemCanPlace = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L4_1 = setdefault
  L5_1 = A3_1
  L6_1 = ESlotGroup
  L6_1 = L6_1.Player
  L4_1 = L4_1(L5_1, L6_1)
  A3_1 = L4_1
  L4_1 = 0
  L5_1 = ipairs
  L6_1 = A2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L11_1 = A0_1
    L10_1 = A0_1.GetSlot
    L12_1 = L9_1
    L13_1 = A3_1
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    L12_1 = L10_1
    L11_1 = L10_1.CalNumOfItemCanPlaced
    L13_1 = A1_1
    L11_1 = L11_1(L12_1, L13_1)
    L4_1 = L4_1 + L11_1
  end
  return L4_1
end

-- Original source =?, lines 1157-1162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetWeaponPropInfoFromUIContext]
InventoryServer.GetWeaponPropInfoFromUIContext = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = Server
  L2_1 = L2_1.ArmedForceServer
  L3_1 = L2_1
  L2_1 = L2_1.GetCurSlotGroupId
  L2_1 = L2_1(L3_1)
  L3_1 = Server
  L3_1 = L3_1.ArmedForceServer
  L4_1 = L3_1
  L3_1 = L3_1.GetMPCurTempBagId
  L3_1 = L3_1(L4_1)
  L5_1 = A0_1
  L4_1 = A0_1.GetWeaponPropInfo
  L6_1 = A1_1
  L7_1 = L2_1
  L8_1 = L3_1
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
  return L4_1
end

-- Original source =?, lines 1168-1192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetWeaponPropInfo]
InventoryServer.GetWeaponPropInfo = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = ESlotGroup
  L4_1 = L4_1.MPApply
  if A2_1 ~= L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1.GetItemByGid
    L6_1 = A1_1
    L7_1 = A2_1
    L4_1 = L4_1(L5_1, L6_1, L7_1)
    if L4_1 == nil then
      L5_1 = nil
      return L5_1
    else
      L6_1 = L4_1
      L5_1 = L4_1.GetRawPropInfo
      L5_1 = L5_1(L6_1)
      L6_1 = Server
      L6_1 = L6_1.GunsmithServer
      L7_1 = L6_1
      L6_1 = L6_1.GetDataStore
      L6_1 = L6_1(L7_1)
      L7_1 = L6_1
      L6_1 = L6_1.OverrideSkinInfo2PropInfo
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
      return L5_1
    end
  end
  L4_1 = Server
  L4_1 = L4_1.ArmedForceServer
  L5_1 = L4_1
  L4_1 = L4_1.GetModifyPropInfoByExpertBagIdAndGid
  L6_1 = A3_1
  L7_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  if L4_1 ~= nil then
    return L4_1
  end
  L6_1 = A0_1
  L5_1 = A0_1.GetItemByGid
  L7_1 = A1_1
  L8_1 = ESlotGroup
  L8_1 = L8_1.MPApply
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  if L5_1 == nil then
    L6_1 = nil
    return L6_1
  end
  L7_1 = L5_1
  L6_1 = L5_1.GetRawPropInfo
  L6_1 = L6_1(L7_1)
  L7_1 = Server
  L7_1 = L7_1.GunsmithServer
  L8_1 = L7_1
  L7_1 = L7_1.GetDataStore
  L7_1 = L7_1(L8_1)
  L8_1 = L7_1
  L7_1 = L7_1.OverrideSkinInfo2PropInfo
  L9_1 = L6_1
  L7_1(L8_1, L9_1)
  return L6_1
end

-- Original source =?, lines 1194-1218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetWeaponPropInfoByWeaponID]
InventoryServer.GetWeaponPropInfoByWeaponID = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = ESlotGroup
  L4_1 = L4_1.MPApply
  if A2_1 ~= L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1.GetItemFromID
    L6_1 = A1_1
    L7_1 = A2_1
    L4_1 = L4_1(L5_1, L6_1, L7_1)
    if L4_1 == nil then
      L5_1 = nil
      return L5_1
    else
      L6_1 = L4_1
      L5_1 = L4_1.GetRawPropInfo
      L5_1 = L5_1(L6_1)
      L6_1 = Server
      L6_1 = L6_1.GunsmithServer
      L7_1 = L6_1
      L6_1 = L6_1.GetDataStore
      L6_1 = L6_1(L7_1)
      L7_1 = L6_1
      L6_1 = L6_1.OverrideSkinInfo2PropInfo
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
      return L5_1
    end
  end
  L4_1 = Server
  L4_1 = L4_1.ArmedForceServer
  L5_1 = L4_1
  L4_1 = L4_1.GetModifyPropInfoByExpertBagIdAndWeaponId
  L6_1 = A3_1
  L7_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  if L4_1 ~= nil then
    return L4_1
  end
  L6_1 = A0_1
  L5_1 = A0_1.GetItemFromID
  L7_1 = A1_1
  L8_1 = ESlotGroup
  L8_1 = L8_1.MPApply
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  if L5_1 == nil then
    L6_1 = nil
    return L6_1
  end
  L7_1 = L5_1
  L6_1 = L5_1.GetRawPropInfo
  L6_1 = L6_1(L7_1)
  L7_1 = Server
  L7_1 = L7_1.GunsmithServer
  L8_1 = L7_1
  L7_1 = L7_1.GetDataStore
  L7_1 = L7_1(L8_1)
  L8_1 = L7_1
  L7_1 = L7_1.OverrideSkinInfo2PropInfo
  L9_1 = L6_1
  L7_1(L8_1, L9_1)
  return L6_1
end

-- Original source =?, lines 1220-1226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetWeaponSkinID]
InventoryServer.GetWeaponSkinID = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  L5_1 = A0_1
  L4_1 = A0_1.GetWeaponPropInfo
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
  if L4_1 ~= nil then
    L5_1 = L4_1.weapon
    if L5_1 ~= nil then
      goto lbl_13
    end
  end
  L5_1 = 0
  do return L5_1 end
  ::lbl_13::
  L5_1 = L4_1.weapon
  L5_1 = L5_1.skin_id
  return L5_1
end

-- Original source =?, lines 1228-1234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetWeaponSkinGID]
InventoryServer.GetWeaponSkinGID = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  L5_1 = A0_1
  L4_1 = A0_1.GetWeaponPropInfo
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
  if L4_1 ~= nil then
    L5_1 = L4_1.weapon
    if L5_1 ~= nil then
      goto lbl_13
    end
  end
  L5_1 = 0
  do return L5_1 end
  ::lbl_13::
  L5_1 = L4_1.weapon
  L5_1 = L5_1.skin_gid
  return L5_1
end

-- Original source =?, lines 1240-1246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetRecPartPropInfo]
InventoryServer.GetRecPartPropInfo = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = ESlotGroup
  L5_1 = L5_1.Player
  L3_1 = L3_1(L4_1, L5_1)
  A2_1 = L3_1
  L3_1 = A0_1._allRecParts
  L3_1 = L3_1[A2_1]
  if not L3_1 then
    L3_1 = nil
    return L3_1
  end
  L3_1 = A0_1._allRecParts
  L3_1 = L3_1[A2_1]
  L3_1 = L3_1[A1_1]
  return L3_1
end

-- Original source =?, lines 1248-1251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetAllRecParts]
InventoryServer.GetAllRecParts = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = ESlotGroup
  L4_1 = L4_1.Player
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = A0_1._allRecParts
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 1253-1256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetAllWeaponParts]
InventoryServer.GetAllWeaponParts = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = ESlotGroup
  L4_1 = L4_1.Player
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = A0_1._allWeaponParts
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 1260-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetWarehouseRefSlotTypes]
InventoryServer.GetWarehouseRefSlotTypes = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L1_1 = {}
  L2_1 = ESlotType
  L2_1 = L2_1.MainWeaponLeft
  L3_1 = ESlotType
  L3_1 = L3_1.MainWeaponRight
  L4_1 = ESlotType
  L4_1 = L4_1.Helmet
  L5_1 = ESlotType
  L5_1 = L5_1.BreastPlate
  L6_1 = ESlotType
  L6_1 = L6_1.Bag
  L7_1 = ESlotType
  L7_1 = L7_1.ChestHanging
  L8_1 = ESlotType
  L8_1 = L8_1.KeyChain
  L9_1 = ESlotType
  L9_1 = L9_1.SafeBox
  L10_1 = ESlotType
  L10_1 = L10_1.Pocket
  L11_1 = ESlotType
  L11_1 = L11_1.ChestHangingContainer
  L12_1 = ESlotType
  L12_1 = L12_1.BagContainer
  L13_1 = ESlotType
  L13_1 = L13_1.SafeBoxContainer
  L14_1 = ESlotType
  L14_1 = L14_1.KeyChainContainer
  L15_1 = ESlotType
  L15_1 = L15_1.Pistrol
  L16_1 = ESlotType
  L16_1 = L16_1.MeleeWeapon
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L1_1[3] = L4_1
  L1_1[4] = L5_1
  L1_1[5] = L6_1
  L1_1[6] = L7_1
  L1_1[7] = L8_1
  L1_1[8] = L9_1
  L1_1[9] = L10_1
  L1_1[10] = L11_1
  L1_1[11] = L12_1
  L1_1[12] = L13_1
  L1_1[13] = L14_1
  L1_1[14] = L15_1
  L1_1[15] = L16_1
  L3_1 = A0_1
  L2_1 = A0_1.GetAllDepositIds
  L2_1 = L2_1(L3_1)
  L3_1 = table
  L3_1 = L3_1.append
  L4_1 = L1_1
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  return L1_1
end

-- Original source =?, lines 1289-1316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetWarehouseValue]
InventoryServer.GetWarehouseValue = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L1_1 = 0
  L2_1 = 0
  L4_1 = A0_1
  L3_1 = A0_1.GetWarehouseRefSlotTypes
  L3_1 = L3_1(L4_1)
  L4_1 = ipairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L10_1 = A0_1
    L9_1 = A0_1.GetSlot
    L11_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 then
      L10_1 = ipairs
      L12_1 = L9_1
      L11_1 = L9_1.GetItems
      L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L11_1(L12_1)
      L10_1, L11_1, L12_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
      for L13_1, L14_1 in L10_1, L11_1, L12_1 do
        L16_1 = L14_1
        L15_1 = L14_1.IsInvisibleItem
        L15_1 = L15_1(L16_1)
        if not L15_1 then
          L16_1 = L14_1
          L15_1 = L14_1.GetTotalSellPrice
          L15_1 = L15_1(L16_1)
          L1_1 = L1_1 + L15_1
          L2_1 = L2_1 + 1
        end
      end
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1._GetCurrentExtMapping
  L4_1 = L4_1(L5_1)
  L5_1 = pairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = Server
    L10_1 = L10_1.InventoryServer
    L11_1 = L10_1
    L10_1 = L10_1.GetSlot
    L12_1 = L8_1
    L10_1 = L10_1(L11_1, L12_1)
    L12_1 = L10_1
    L11_1 = L10_1.GetEquipItem
    L11_1 = L11_1(L12_1)
    if not L11_1 then
      L12_1 = _UPVALUE1_
      L13_1 = "extItem not exist, extId:"
      L14_1 = L8_1
      L15_1 = " depositId:"
      L16_1 = L9_1
      L13_1 = L13_1 .. L14_1 .. L15_1 .. L16_1
      L12_1(L13_1)
    else
      L13_1 = L11_1
      L12_1 = L11_1.GetTotalSellPrice
      L12_1 = L12_1(L13_1)
      L1_1 = L1_1 + L12_1
    end
  end
  return L1_1
end

-- Original source =?, lines 1319-1336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:FindValuableItem]
InventoryServer.FindValuableItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = {}
  L2_1 = ESlotType
  L2_1 = L2_1.Pocket
  L3_1 = ESlotType
  L3_1 = L3_1.ChestHangingContainer
  L4_1 = ESlotType
  L4_1 = L4_1.BagContainer
  L5_1 = ESlotType
  L5_1 = L5_1.SafeBoxContainer
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L1_1[3] = L4_1
  L1_1[4] = L5_1
  L2_1 = 0
  L3_1 = ipairs
  L4_1 = L1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L9_1 = A0_1
    L8_1 = A0_1.GetSlot
    L10_1 = L7_1
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 then
      L9_1 = ipairs
      L11_1 = L8_1
      L10_1 = L8_1.GetItems
      L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L10_1(L11_1)
      L9_1, L10_1, L11_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      for L12_1, L13_1 in L9_1, L10_1, L11_1 do
        L15_1 = L13_1
        L14_1 = L13_1.GetTotalSellPrice
        L14_1 = L14_1(L15_1)
        L2_1 = L2_1 + L14_1
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1338-1341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:SetEditMode]
InventoryServer.SetEditMode = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  A0_1.curEditMode = A1_1
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtFreshEditModeChange
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1343-1345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetEditMode]
InventoryServer.GetEditMode = function(A0_1)
  local L1_1
  L1_1 = A0_1.curEditMode
  return L1_1
end

-- Original source =?, lines 1348-1356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetKeyChainItem]
InventoryServer.GetKeyChainItem = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GetSlot
  L3_1 = ESlotType
  L3_1 = L3_1.KeyChain
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetEquipItem
    L2_1 = L2_1(L3_1)
    if L2_1 then
      return L2_1
    end
  end
end

-- Original source =?, lines 1358-1366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetBagItem]
InventoryServer.GetBagItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.GetSlot
  L3_1 = ESlotType
  L3_1 = L3_1.Bag
  L4_1 = _UPVALUE1_.GetSelfSlotGroup
  L4_1 = L4_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetEquipItem
    L2_1 = L2_1(L3_1)
    if L2_1 then
      return L2_1
    end
  end
end

-- Original source =?, lines 1368-1376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetChestHangingItem]
InventoryServer.GetChestHangingItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.GetSlot
  L3_1 = ESlotType
  L3_1 = L3_1.ChestHanging
  L4_1 = _UPVALUE1_.GetSelfSlotGroup
  L4_1 = L4_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetEquipItem
    L2_1 = L2_1(L3_1)
    if L2_1 then
      return L2_1
    end
  end
end

-- Original source =?, lines 1378-1388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckMapLocked]
InventoryServer.CheckMapLocked = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L3_1 = A0_1
  L2_1 = A0_1.GetSlot
  L4_1 = ESlotType
  L4_1 = L4_1.KeyChainContainer
  L2_1 = L2_1(L3_1, L4_1)
  L4_1 = L2_1
  L3_1 = L2_1.GetSpaceByIndex
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = true
  if L3_1 then
    L6_1 = L3_1
    L5_1 = L3_1.IsFullyLocked
    L5_1 = L5_1(L6_1)
    L4_1 = L5_1
  end
  return L4_1
end

-- Original source =?, lines 1390-1428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckExtItemCanLvlUp]
InventoryServer.CheckExtItemCanLvlUp = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L2_1 = A0_1._mapExtItemToExchangeIdList
  if not L2_1 then
    L2_1 = {}
    A0_1._mapExtItemToExchangeIdList = L2_1
    L2_1 = Server
    L2_1 = L2_1.ShopServer
    L3_1 = L2_1
    L2_1 = L2_1.GetShopItemsForExchange
    L2_1 = L2_1(L3_1)
    L3_1 = pairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1.item
      L9_1 = _UPVALUE1_.IsExtendItem
      L10_1 = L8_1
      L9_1 = L9_1(L10_1)
      if L9_1 then
        L10_1 = L7_1
        L9_1 = L7_1.GetCostList
        L9_1 = L9_1(L10_1)
        L10_1 = ipairs
        L11_1 = L9_1
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L15_1 = L14_1.itemId
          L16_1 = _UPVALUE2_.GetMainTypeById
          L17_1 = L15_1
          L16_1 = L16_1(L17_1)
          L17_1 = _UPVALUE2_.GetSubTypeById
          L18_1 = L15_1
          L17_1 = L17_1(L18_1)
          L18_1 = 11
          L19_1 = EItemType
          L19_1 = L19_1.ExtendItem
          if L16_1 == L19_1 and L17_1 ~= L18_1 then
            L19_1 = A0_1._mapExtItemToExchangeIdList
            L19_1 = L19_1[L15_1]
            if not L19_1 then
              L19_1 = A0_1._mapExtItemToExchangeIdList
              L20_1 = {}
              L19_1[L15_1] = L20_1
            end
            L19_1 = A0_1._mapExtItemToExchangeIdList
            L19_1 = L19_1[L15_1]
            L20_1 = table
            L20_1 = L20_1.insert
            L21_1 = L19_1
            L22_1 = L7_1.exchangeId
            L20_1(L21_1, L22_1)
          end
        end
      end
    end
  end
  L2_1 = A0_1._mapExtItemToExchangeIdList
  L2_1 = L2_1[A1_1]
  if L2_1 then
    L3_1 = ipairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = Server
      L8_1 = L8_1.ShopServer
      L9_1 = L8_1
      L8_1 = L8_1.GetShopItemByExchangeId
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 then
        L10_1 = L8_1
        L9_1 = L8_1.GetIsSufficient
        L9_1 = L9_1(L10_1)
        if L9_1 then
          L10_1 = L8_1
          L9_1 = L8_1.GetIsCostEnough
          L11_1 = 1
          L9_1 = L9_1(L10_1, L11_1)
          if L9_1 then
            L9_1 = true
            return L9_1
          end
        end
      end
    end
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 1430-1433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:NotifyEnterSettlement]
InventoryServer.NotifyEnterSettlement = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = LuaTickController
  L2_1 = L1_1
  L1_1 = L1_1.Get
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.RegisterTick
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1435-1438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:HasEquipThisSlot]
InventoryServer.HasEquipThisSlot = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSlot
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L4_1 = L2_1
  L3_1 = L2_1.GetEquipItem
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1 ~= nil
  return L3_1
end

-- Original source =?, lines 1441-1447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetSOLWeaponSkinIDFromBaseWeaponID]
InventoryServer.GetSOLWeaponSkinIDFromBaseWeaponID = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1._weaponSkinSetups
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L3_1 = 0
    return L3_1
  end
  L3_1 = L2_1.skin_id
  return L3_1
end

-- Original source =?, lines 1450-1456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetSOLWeaponSkinGUIDFromBaseWeaponID]
InventoryServer.GetSOLWeaponSkinGUIDFromBaseWeaponID = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1._weaponSkinSetups
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L3_1 = 0
    return L3_1
  end
  L3_1 = L2_1.skin_gid
  return L3_1
end

-- Original source =?, lines 1459-1465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetWeaponPendantIDFromBaseWeaponID]
InventoryServer.GetWeaponPendantIDFromBaseWeaponID = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1._weaponSkinSetups
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L3_1 = 0
    return L3_1
  end
  L3_1 = L2_1.pendant_id
  return L3_1
end

-- Original source =?, lines 1468-1474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetWeaponPendantGUIDFromBaseWeaponID]
InventoryServer.GetWeaponPendantGUIDFromBaseWeaponID = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1._weaponSkinSetups
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L3_1 = 0
    return L3_1
  end
  L3_1 = L2_1.pendant_gid
  return L3_1
end

-- Original source =?, lines 1478-1483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckMainWarehouseFull]
InventoryServer.CheckMainWarehouseFull = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.GetSlot
  L3_1 = ESlotType
  L3_1 = L3_1.MainContainer
  L1_1 = L1_1(L2_1, L3_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetUsedCapacity
  L2_1 = L2_1(L3_1)
  L4_1 = L1_1
  L3_1 = L1_1.GetTotalCapacity
  L3_1 = L3_1(L4_1)
  L4_1 = L2_1 >= L3_1
  return L4_1
end

-- Original source =?, lines 1487-1492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:CheckMainWarehousePercent]
InventoryServer.CheckMainWarehousePercent = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1.GetSlot
  L4_1 = ESlotType
  L4_1 = L4_1.MainContainer
  L2_1 = L2_1(L3_1, L4_1)
  L4_1 = L2_1
  L3_1 = L2_1.GetUsedCapacity
  L3_1 = L3_1(L4_1)
  L5_1 = L2_1
  L4_1 = L2_1.GetTotalCapacity
  L4_1 = L4_1(L5_1)
  L5_1 = L4_1 * A1_1
  L5_1 = L3_1 >= L5_1
  return L5_1
end

-- Original source =?, lines 1495-1500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetMainWarehousePercent]
InventoryServer.GetMainWarehousePercent = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.GetSlot
  L3_1 = ESlotType
  L3_1 = L3_1.MainContainer
  L1_1 = L1_1(L2_1, L3_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetUsedCapacity
  L2_1 = L2_1(L3_1)
  L4_1 = L1_1
  L3_1 = L1_1.GetTotalCapacity
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = 1
  end
  L4_1 = L2_1 / L3_1
  return L4_1
end

-- Original source =?, lines 1505-1507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetAllItemGids]
InventoryServer.GetAllItemGids = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.GetUserArray
  L3_1 = "UserObtained"
  L4_1 = {}
  return L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 1508-1512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:AddAllItemGid]
InventoryServer.AddAllItemGid = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.GetUserArray
  L4_1 = "UserObtained"
  L5_1 = {}
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = table
  L3_1 = L3_1.insert
  L4_1 = L2_1
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.SetUserArray
  L5_1 = "UserObtained"
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1513-1517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:RemoveAllItemGid]
InventoryServer.RemoveAllItemGid = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.GetUserArray
  L4_1 = "UserObtained"
  L5_1 = {}
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = table
  L3_1 = L3_1.removebyvalue
  L4_1 = L2_1
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.SetUserArray
  L5_1 = "UserObtained"
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1518-1520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:SetAllItemGids]
InventoryServer.SetAllItemGids = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.SetUserArray
  L4_1 = "UserObtained"
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1522-1525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetSOLMeleeWeaponsItemsById]
InventoryServer.GetSOLMeleeWeaponsItemsById = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = setdefault
  L3_1 = A0_1._meleeWeapons
  L4_1 = {}
  L2_1 = L2_1(L3_1, L4_1)
  A0_1._meleeWeapons = L2_1
  L2_1 = A0_1._meleeWeapons
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 1527-1548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetSafeBoxItems]
InventoryServer.GetSafeBoxItems = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1._permissionItems
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L8_1 = L6_1
    L7_1 = L6_1.GetFeature
    L9_1 = EFeatureType
    L9_1 = L9_1.Equipment
    L7_1 = L7_1(L8_1, L9_1)
    L9_1 = L7_1
    L8_1 = L7_1.IsSafeBox
    L8_1 = L8_1(L9_1)
    if L8_1 then
      L9_1 = L7_1
      L8_1 = L7_1.IsNetBarSafeBox
      L8_1 = L8_1(L9_1)
      if not L8_1 then
        L8_1 = table
        L8_1 = L8_1.insert
        L9_1 = L1_1
        L10_1 = L6_1
        L8_1(L9_1, L10_1)
      else
        L8_1 = Server
        L8_1 = L8_1.RoleInfoServer
        L9_1 = L8_1
        L8_1 = L8_1.GetNetBarPrivilegeLevel
        L8_1 = L8_1(L9_1)
        if 4 <= L8_1 then
          L8_1 = table
          L8_1 = L8_1.insert
          L9_1 = L1_1
          L10_1 = L6_1
          L8_1(L9_1, L10_1)
        end
      end
    end
  end

  function L2_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2.id
    L3_2 = A1_2.id
    L4_2 = L2_2 < L3_2
    return L4_2
  end

  L3_1 = table
  L3_1 = L3_1.sort
  L4_1 = L1_1
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  return L1_1
end

-- Original source =?, lines 1550-1567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetKeyChainItems]
InventoryServer.GetKeyChainItems = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1._permissionItems
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L8_1 = L6_1
    L7_1 = L6_1.GetFeature
    L9_1 = EFeatureType
    L9_1 = L9_1.Equipment
    L7_1 = L7_1(L8_1, L9_1)
    L9_1 = L7_1
    L8_1 = L7_1.GetExpiredStatus
    L8_1 = L8_1(L9_1)
    L10_1 = L7_1
    L9_1 = L7_1.IsKeyChain
    L9_1 = L9_1(L10_1)
    if L9_1 and not L8_1 then
      L9_1 = table
      L9_1 = L9_1.insert
      L10_1 = L1_1
      L11_1 = L6_1
      L9_1(L10_1, L11_1)
    end
  end

  function L2_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2.id
    L3_2 = A1_2.id
    L4_2 = L2_2 < L3_2
    return L4_2
  end

  L3_1 = table
  L3_1 = L3_1.sort
  L4_1 = L1_1
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  return L1_1
end

-- Original source =?, lines 1577-1594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_InternalCreateNewItem]
InventoryServer.InternalCreateNewItem = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = nil
  if A2_1 then
    L5_1 = A0_1._allRecParts
    if L5_1 then
      L5_1 = CheckItemHasConfig
      L6_1 = A1_1.id
      L5_1 = L5_1(L6_1)
      if L5_1 then
        L6_1 = A0_1
        L5_1 = A0_1.CreateNewItem
        L7_1 = A1_1
        L8_1 = A2_1
        L9_1 = A3_1
        L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
        L4_1 = L5_1
        L6_1 = A2_1
        L5_1 = A2_1.GetSlotGroup
        L5_1 = L5_1(L6_1)
        L6_1 = _UPVALUE1_.ESlotGroup
        L6_1 = L6_1.Player
        if L5_1 ~= L6_1 then
          L6_1 = _UPVALUE1_.ESlotGroup
          L6_1 = L6_1.MPApply
          if L5_1 ~= L6_1 then
            L6_1 = _UPVALUE1_.ESlotGroup
            L6_1 = L6_1.SOLChallenge
            if L5_1 ~= L6_1 then
              goto lbl_65
            end
          end
        end
        L6_1 = _UPVALUE2_.IsArmedForceUniquePropByItem
        L7_1 = L4_1
        L6_1 = L6_1(L7_1)
        if not L6_1 then
          L6_1 = A0_1._allRecParts
          L6_1 = L6_1[L5_1]
          if L6_1 then
            L6_1 = _UPVALUE3_.IsAssembledWeapon
            L7_1 = L4_1.id
            L6_1 = L6_1(L7_1)
            if L6_1 then
              L6_1 = L4_1.itemMainType
              L7_1 = _UPVALUE1_.EItemType
              L7_1 = L7_1.Receiver
              if L6_1 == L7_1 then
                L6_1 = A0_1._allRecParts
                L6_1 = L6_1[L5_1]
                L7_1 = A1_1.gid
                L6_1[L7_1] = L4_1
              else
                L6_1 = L4_1.itemMainType
                L7_1 = _UPVALUE1_.EItemType
                L7_1 = L7_1.Adapter
                if L6_1 == L7_1 then
                  L6_1 = A0_1._allWeaponParts
                  L6_1 = L6_1[L5_1]
                  L7_1 = A1_1.gid
                  L6_1[L7_1] = L4_1
                end
              end
            end
          end
        end
      end
    end
  end
  ::lbl_65::
  return L4_1
end

-- Original source =?, lines 1609-1633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_PreloadItemIcon]
InventoryServer.PreloadItemIcon = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = PRELOAD_ITEM_ICON
  if not L2_1 then
    return
  end
  L2_1 = false
  L3_1 = PRELOAD_ITEM_ICON_ONLY_FIRST_PAGE
  if L3_1 then
    L4_1 = A1_1
    L3_1 = A1_1.GetRawPropInfo
    L3_1 = L3_1(L4_1)
    L3_1 = L3_1.loc
    L4_1 = L3_1.pos
    L4_1 = _UPVALUE1_[L4_1]
    if L4_1 then
      L4_1 = L3_1.pos
      L5_1 = _UPVALUE2_.ESlotType
      L5_1 = L5_1.MainContainer
      if L4_1 == L5_1 then
        L4_1 = L3_1.y
        L5_1 = _UPVALUE3_
        if L4_1 <= L5_1 then
          L2_1 = true
        end
      else
        L2_1 = true
      end
    end
  else
    L2_1 = true
  end
  if L2_1 then
    L3_1 = _UPVALUE2_.RuntimeIconTool
    L3_1 = L3_1.PreLoadItemIcon
    L4_1 = A1_1
    L3_1(L4_1)
  end
end

-- Original source =?, lines 1635-1640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_LocalSetAutoSort]
InventoryServer.LocalSetAutoSort = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1._bAutoSort
  if A1_1 ~= L2_1 then
    L2_1 = _ENV
    L3_1 = "LocalSetAutoSort"
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
    A0_1._bAutoSort = A1_1
  end
end

-- Original source =?, lines 1643-1645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:_OnItemRemoved]
InventoryServer.OnItemRemoved = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L4_1 = A0_1
  L3_1 = A0_1.RemoveItemFromList
  L5_1 = A1_1.instanceId
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1659-1697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:FindMatchPresetItem]
InventoryServer.FindMatchPresetItem = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = A0_1
  L2_1 = A0_1.GetItemsById
  L4_1 = A1_1.id
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = #L2_1
  if L3_1 == 0 then
    L3_1 = nil
    return L3_1
  else
    L3_1 = table
    L3_1 = L3_1.sort
    L4_1 = L2_1
    
    function L5_1(A0_2, A1_2)
      local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
      L2_2 = 0
      L3_2 = 0
      L5_2 = A0_2
      L4_2 = A0_2.GetFeature
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.GetFeature
      L5_2 = L5_2(L6_2)
      if L4_2 then
        L6_2 = L4_2.GetDurabilityCurValue
        if L6_2 then
          L7_2 = L4_2
          L6_2 = L4_2.GetDurabilityCurValue
          L6_2 = L6_2(L7_2)
          L2_2 = L6_2
        end
      end
      if L5_2 then
        L6_2 = L5_2.GetDurabilityCurValue
        if L6_2 then
          L7_2 = L5_2
          L6_2 = L5_2.GetDurabilityCurValue
          L6_2 = L6_2(L7_2)
          L3_2 = L6_2
        end
      end
      L7_2 = A0_2
      L6_2 = A0_2.IsEquipped
      L6_2 = L6_2(L7_2)
      L8_2 = A1_2
      L7_2 = A1_2.IsEquipped
      L7_2 = L7_2(L8_2)
      if L6_2 ~= L7_2 then
        L7_2 = A0_2
        L6_2 = A0_2.IsEquipped
        return L6_2(L7_2)
      else
        L7_2 = A0_2
        L6_2 = A0_2.CheckIsBind
        L6_2 = L6_2(L7_2)
        L8_2 = A0_2
        L7_2 = A0_2.CheckIsBind
        L7_2 = L7_2(L8_2)
        if L6_2 ~= L7_2 then
          L7_2 = A0_2
          L6_2 = A0_2.CheckIsBind
          return L6_2(L7_2)
        elseif L2_2 ~= L3_2 then
          L6_2 = L2_2 > L3_2
          return L6_2
        else
          L6_2 = A0_2.instanceId
          L7_2 = A1_2.instanceId
          L6_2 = L6_2 < L7_2
          return L6_2
        end
      end
    end
    
    L3_1(L4_1, L5_1)
    L3_1 = {}
    L4_1 = pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE1_.CompareItem
      L10_1 = L8_1
      L11_1 = A1_1
      L9_1 = L9_1(L10_1, L11_1)
      if L9_1 then
        L9_1 = table
        L9_1 = L9_1.insert
        L10_1 = L3_1
        L11_1 = L8_1
        L9_1(L10_1, L11_1)
      end
    end
    L4_1 = #L3_1
    if L4_1 == 0 then
      L4_1 = nil
      return L4_1
    else
      L4_1 = L3_1[1]
      return L4_1
    end
  end
end

-- Original source =?, lines 1701-1710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:GetAllKeys]
InventoryServer.GetAllKeys = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetItemsIterator
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.InSlot
    L8_1 = L7_1
    L7_1 = L7_1.IsDepositorySlot
    L7_1 = L7_1(L8_1)
    if not L7_1 then
      L8_1 = L6_1
      L7_1 = L6_1.GetFeatureType
      L7_1 = L7_1(L8_1)
      L8_1 = EFeatureType
      L8_1 = L8_1.Key
      if L7_1 == L8_1 then
        L7_1 = table
        L7_1 = L7_1.insert
        L8_1 = L1_1
        L9_1 = L6_1.id
        L7_1(L8_1, L9_1)
      end
    end
  end
  L2_1 = table
  L2_1 = L2_1.unique
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L1_1 = L2_1
  return L1_1
end

return InventoryServer
