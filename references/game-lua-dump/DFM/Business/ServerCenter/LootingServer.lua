-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.LootingServer
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingServer = {}

-- Original source =?, lines 61-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_PrintPropChange].<upvalue:(*no name)>
LootingServer.PrintPropChange = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = pairs
  L2_1 = PropChangeType
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    if L5_1 == A0_1 then
      L6_1 = "PropChangeType."
      L7_1 = L4_1
      L6_1 = L6_1 .. L7_1
      return L6_1
    end
  end
end

-- Original source =?, lines 84-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:Ctor]
LootingServer.Ctor = function(A0_1)
  local L1_1, L2_1
  A0_1.NEARBY_PICKUP_LENGTH = 5
  A0_1.NEARBY_PICKUP_MIN_HEIGHT = 5
  A0_1.NEARBY_PICKUP_MAX_HEIGHT = 999
  A0_1.NEARBY_PICKUP_HEIGHT_COMPLEMENTATION = 0
  L1_1 = DEADBODY_MIN_HEIGHT
  A0_1.DEADBODY_MIN_HEIGHT = L1_1
  L1_1 = DEADBODY_HEIGHT_COMPLEMENTATION
  A0_1.DEADBODY_HEIGHT_COMPLEMENTATION = L1_1
  L1_1 = MAX_LOOTING_DISTANCE
  A0_1.MAX_LOOTING_DISTANCE = L1_1
  A0_1.USE_FAST_ARRAY_REPLICATION = true
  A0_1.DELAY_FETCH_PLAYER_ITEMS = true
  A0_1.USE_DIFF_REVERT_PREBEHAVE = true
  L1_1 = _UPVALUE1_.GetConsoleVariableRefBoolValue
  L2_1 = "loot.UseRPCReplication4ItemArray"
  L1_1 = L1_1(L2_1)
  A0_1.USE_RPC_REPLICATION = L1_1
  A0_1.DELAY_DATA_UPDATE = false
  A0_1.ITEM_MOVE_TIMEOUT_SECONDS = 3
  A0_1.ITEM_MOVE_TIMEOUT_REVERT = true
  A0_1.ITEM_MOVE_TIMEOUT_REFRESH_UI = true
  A0_1.ITEM_MOVE_TIMEOUT_REMOVE_CACHE = true
  A0_1.USE_DELAY_RELOAD_CONTAINER = true
  A0_1.FORCE_FRAME_DURATION = 0
  L2_1 = A0_1
  L1_1 = A0_1.ResetLootingServerData
  L1_1(L2_1)
end

-- Original source =?, lines 117-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:ResetLootingServerData]
LootingServer.ResetLootingServerData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "ResetLootingServerData"
  L1_1(L2_1)
  A0_1._bAutoSortSpace = false
  L1_1 = {}
  A0_1._slotItemMap = L1_1
  L1_1 = {}
  A0_1._cacheRecentMoveCmds = L1_1
  A0_1._interactorType = nil
  A0_1._currentSelectorData = nil
  L1_1 = {}
  A0_1._nearbyPickupMapping = L1_1
  L1_1 = {}
  A0_1._itemMoveEvents = L1_1
  L1_1 = {}
  A0_1._itemMoveFrameTaskIds = L1_1
  A0_1._updateFrame = -1
  A0_1.introDelayHandle = 0
  A0_1.currentFocus = nil
  A0_1._bHasFetchedPlayerItems = false
  L1_1 = {}
  A0_1._propChangeList = L1_1
  L1_1 = _UPVALUE1_.Create
  L2_1 = A0_1._CreatePropChange
  L3_1 = A0_1
  L4_1 = 10
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._propChangePool = L1_1
  L1_1 = {}
  A0_1._cachedData = L1_1
  A0_1.highValueItemGid = 0
  A0_1.bSpecialInspect = false
  A0_1.bInspectFootball = false
  A0_1.bPlayPoker = false
  A0_1._currentCmdGid = 0
  A0_1._openBagTimeoutTimer = nil
  L1_1 = {}
  A0_1.gid2LastMoveTime = L1_1
  A0_1._bNeedReloadAllItems = false
  A0_1._needReloadContainerGid = nil
  A0_1._hasSendNightInfo = false
  A0_1._nextTickTime = 0
  L1_1 = {}
  A0_1._lastSearchLootObj = L1_1
  A0_1.lastSendCmdGid = 0
  A0_1._lastPrintLogTime = 0
  A0_1._obPlayerUin = 0
  A0_1._obLootObjUniqueID = nil
  L1_1 = _UPVALUE2_
  L1_1 = L1_1()
  A0_1.CombineItemCheckParam = L1_1
end

-- Original source =?, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:IsUsingFastArrayReplication]
LootingServer.IsUsingFastArrayReplication = function(A0_1)
  local L1_1
  L1_1 = A0_1.USE_FAST_ARRAY_REPLICATION
  if L1_1 then
    L1_1 = IsNetModeStandalone
    L1_1 = L1_1()
    L1_1 = not L1_1
  end
  return L1_1
end

-- Original source =?, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:MarkItemDirty]
LootingServer.MarkItemDirty = function(A0_1, A1_1)
end

-- Original source =?, lines 192-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:AddPendingItemMoveEvent]
LootingServer.AddPendingItemMoveEvent = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = _ENV
  L3_1 = "LootingServer:AddPendingItemMoveEvent"
  L4_1 = A1_1.item
  L4_1 = L4_1.name
  L5_1 = A1_1.item
  L5_1 = L5_1.gid
  L6_1 = "PropChangeType."
  L7_1 = _UPVALUE1_.enum2string
  L8_1 = _UPVALUE1_.PropChangeType
  L9_1 = A1_1.Reason
  L7_1 = L7_1(L8_1, L9_1)
  L6_1 = L6_1 .. L7_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = A0_1._itemMoveEvents
  L3_1 = A1_1.item
  L2_1[L3_1] = A1_1
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.LuaFramingManager
  L3_1 = L2_1
  L2_1 = L2_1.RegisterFrameTask
  L4_1 = A0_1._ItemMoveImpl
  L5_1 = A0_1
  L6_1 = {}
  L7_1 = A1_1
  L6_1[1] = L7_1
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
  if L2_1 then
    L3_1 = A0_1._itemMoveFrameTaskIds
    L3_1[A1_1] = L2_1
  end
end

-- Original source =?, lines 202-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:AddPendingItemMoveEvents]
LootingServer.AddPendingItemMoveEvents = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtLootingItemPreMove
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = GetItemGidsNeedScrollTo
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.ipairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.item
    if L8_1 then
      L8_1 = L7_1.item
      L8_1 = L8_1.gid
      L8_1 = L2_1[L8_1]
      if L8_1 then
        goto lbl_22
      end
    end
    L8_1 = false
    ::lbl_22::
    L7_1.bNeedScrollTo = L8_1
    L9_1 = A0_1
    L8_1 = A0_1.AddPendingItemMoveEvent
    L10_1 = L7_1
    L8_1(L9_1, L10_1)
  end
end

-- Original source =?, lines 212-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_ItemMoveImpl]
LootingServer.ItemMoveImpl = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = _ENV
  L3_1 = "LootingServer:_ItemMoveImpl"
  L4_1 = A1_1.item
  L4_1 = L4_1.name
  L5_1 = A1_1.item
  L5_1 = L5_1.gid
  L6_1 = "PropChangeType."
  L7_1 = _UPVALUE1_.enum2string
  L8_1 = _UPVALUE1_.PropChangeType
  L9_1 = A1_1.Reason
  L7_1 = L7_1(L8_1, L9_1)
  L6_1 = L6_1 .. L7_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = A0_1._itemMoveEvents
  L3_1 = A1_1.item
  L2_1[L3_1] = nil
  L2_1 = A0_1._itemMoveFrameTaskIds
  L2_1[A1_1] = nil
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtLootingItemMove
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:CheckItemPendingMove]
LootingServer.CheckItemPendingMove = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._itemMoveEvents
  L2_1 = L2_1[A1_1]
  L2_1 = L2_1 ~= nil
  return L2_1
end

-- Original source =?, lines 228-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:OnInitServer]
LootingServer.OnInitServer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = GetGameInstance
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnGameInventoryPickupContainerSubPickupsChanged
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnPickupContainerSubPickupsChanged
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnGameInventoryPickupContainerRepDataChanged
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnPickupContainerRepDataChanged
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnGameInventoryItemListChanged
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnInventoryItemListChanged
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OBOnRepInventoryRepData
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OBOnRepInventoryRepData
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnGameInventoryClientInitialize
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnInventoryClientInitialize
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnGameInventoryPickupChanged
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnGameCurrentPotentialInteractorsChange
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnRepUseItemInfo
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnRepUseItemInfo
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnClientPickupChanged
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnClientPickupChanged
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnItemArrayPostReplicatedAdd
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnItemArrayPostReplicatedAdd
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnItemArrayPreReplicatedRemove
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnItemArrayPreReplicatedRemove
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnItemArrayPostReplicatedChange
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnItemArrayPostReplicatedChange
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnNotifyItemSourceInvalid
  L3_1 = L2_1
  L2_1 = L2_1.Bind
  L4_1 = A0_1._OnNotifyItemSourceInvalid
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.Get
  L2_1 = L2_1()
  L2_1 = L2_1.OnActorProxyUpdate
  L3_1 = L2_1
  L2_1 = L2_1.Add
  L4_1 = A0_1._OnActorProxyUpdate
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = {}
  L3_1 = LuaEvent
  L4_1 = L3_1
  L3_1 = L3_1.NewIns
  L5_1 = "LootingServer.evtSmallBag2BigBag"
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.evtSmallBag2BigBag = L3_1
  L3_1 = LuaEvent
  L4_1 = L3_1
  L3_1 = L3_1.NewIns
  L5_1 = "LootingServer.evtLootingItemPreMove"
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.evtLootingItemPreMove = L3_1
  L3_1 = LuaEvent
  L4_1 = L3_1
  L3_1 = L3_1.NewIns
  L5_1 = "LootingServer.evtLootingItemMove"
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.evtLootingItemMove = L3_1
  L3_1 = LuaEvent
  L4_1 = L3_1
  L3_1 = L3_1.NewIns
  L5_1 = "LootingServer.evtPlayerItemsFetched"
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.evtPlayerItemsFetched = L3_1
  L3_1 = LuaEvent
  L4_1 = L3_1
  L3_1 = L3_1.NewIns
  L5_1 = "LootingServer.evtItemMoveFail"
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.evtItemMoveFail = L3_1
  L3_1 = LuaEvent
  L4_1 = L3_1
  L3_1 = L3_1.NewIns
  L5_1 = "LootingServer.evtBoxDataChange"
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.evtBoxDataChange = L3_1
  L3_1 = LuaEvent
  L4_1 = L3_1
  L3_1 = L3_1.NewIns
  L5_1 = "LootingServer.evtItemMoveTimeOutRefreshUI"
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.evtItemMoveTimeOutRefreshUI = L3_1
  L3_1 = LuaEvent
  L4_1 = L3_1
  L3_1 = L3_1.NewIns
  L5_1 = "LootingServer.evtLootObjHasUnSearchedItemStateChange"
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.evtLootObjHasUnSearchedItemStateChange = L3_1
  L3_1 = LuaEvent
  L4_1 = L3_1
  L3_1 = L3_1.NewIns
  L5_1 = "LootingServer.evtLootObjInitData"
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.evtLootObjInitData = L3_1
  L3_1 = LuaEvent
  L4_1 = L3_1
  L3_1 = L3_1.NewIns
  L5_1 = "LootingServer.evtShowLootingMezzanine"
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.evtShowLootingMezzanine = L3_1
  A0_1.Events = L2_1
end

-- Original source =?, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:OnDestroyServer]
LootingServer.OnDestroyServer = function(A0_1)
  local L1_1
end

-- Original source =?, lines 271-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:OnGameFlowChangeEnter]
LootingServer.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Game
  if A1_1 == L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.IsInTDMMode
    L2_1 = L2_1(L3_1)
    if L2_1 then
      return
    end
    L2_1 = _UPVALUE1_.IsInTestMap
    L2_1 = L2_1()
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1.ResetLootingServerData
      L2_1(L3_1)
      L3_1 = A0_1
      L2_1 = A0_1.FetchPlayerItems
      L2_1(L3_1)
    end
    L2_1 = Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.GetCharacter
    L2_1 = L2_1(L3_1)
    L3_1 = iscppvalid
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L4_1 = L2_1
      L3_1 = L2_1.SetAllowOutGameTeammatesOBInventory
      L6_1 = A0_1
      L5_1 = A0_1.IsAllowOutGameTeammatesOBInventory
      L5_1, L6_1 = L5_1(L6_1)
      L3_1(L4_1, L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 288-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:LateUpdate]
LootingServer.LateUpdate = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = A0_1.FORCE_FRAME_DURATION
  if 0 < L2_1 then
    L2_1 = TimeUtil
    L2_1 = L2_1.GetCurrentTimeMillis
    L2_1 = L2_1()
    L3_1 = A0_1._nextTickTime
    if L2_1 < L3_1 then
      return
    end
    L3_1 = A0_1.FORCE_FRAME_DURATION
    L3_1 = L2_1 + L3_1
    A0_1._nextTickTime = L3_1
  end
  L2_1 = A0_1._bNeedReloadAllItems
  if L2_1 then
    A0_1._bNeedReloadAllItems = false
    L3_1 = A0_1
    L2_1 = A0_1.ReloadAllItems
    L2_1(L3_1)
  end
  L2_1 = A0_1._propChangeList
  L2_1 = #L2_1
  if 0 < L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1._PreProcessPropChangeList
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1._ProcessPropChangeList
    L4_1 = A0_1._propChangeList
    L2_1(L3_1, L4_1)
    L2_1 = ipairs
    L3_1 = A0_1._propChangeList
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L8_1 = A0_1
      L7_1 = A0_1._FreePropChange
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
    L2_1 = {}
    A0_1._propChangeList = L2_1
    L2_1 = A0_1.Events
    L2_1 = L2_1.evtLootObjHasUnSearchedItemStateChange
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L2_1(L3_1)
  end
  L2_1 = A0_1._bHasFetchedPlayerItems
  if not L2_1 then
    L2_1 = A0_1.DELAY_FETCH_PLAYER_ITEMS
    if L2_1 then
      goto lbl_60
    end
  end
  L2_1 = _UPVALUE1_
  L3_1 = "LootingServer:LateUpdate RemoveTick"
  L2_1(L3_1)
  L2_1 = LuaTickController
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L2_1 = L2_1.RemoveTick
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
  goto lbl_118
  ::lbl_60::
  L2_1 = nil
  L3_1 = TimeUtil
  L3_1 = L3_1.GetCurrentTimeMillis
  L3_1 = L3_1()
  L4_1 = A0_1._lastPrintLogTime
  L4_1 = L3_1 - L4_1
  if 0.1 < L4_1 then
    A0_1._lastPrintLogTime = L3_1
    L2_1 = _UPVALUE2_
  else
    L2_1 = _UPVALUE1_
  end
  L4_1 = Facade
  L4_1 = L4_1.GameFlowManager
  L5_1 = L4_1
  L4_1 = L4_1.GetCharacter
  L4_1 = L4_1(L5_1)
  L5_1 = isvalid
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L5_1 = _UPVALUE3_.Get
    L6_1 = L4_1
    L5_1 = L5_1(L6_1)
    L6_1 = A0_1._cachedData
    L6_1 = L6_1.InvMgr
    if L5_1 == L6_1 then
      L6_1 = L4_1
      L5_1 = L4_1.GetUin
      L5_1 = L5_1(L6_1)
      if L5_1 ~= 0 then
        L6_1 = A0_1
        L5_1 = A0_1.FetchPlayerItems
        L5_1(L6_1)
        L5_1 = LuaTickController
        L6_1 = L5_1
        L5_1 = L5_1.Get
        L5_1 = L5_1(L6_1)
        L6_1 = L5_1
        L5_1 = L5_1.RemoveTick
        L7_1 = A0_1
        L5_1(L6_1, L7_1)
      else
        L5_1 = L2_1
        L6_1 = "LootingServer:LateUpdate character:GetUin() == 0"
        L5_1(L6_1)
      end
    else
      L5_1 = L2_1
      L6_1 = "LootingServer:LateUpdate UInventoryManager.Get(character) ~= self._cachedData.InvMgr"
      L7_1 = _UPVALUE3_.Get
      L8_1 = L4_1
      L7_1 = L7_1(L8_1)
      L8_1 = "~="
      L9_1 = A0_1._cachedData
      L9_1 = L9_1.InvMgr
      L5_1(L6_1, L7_1, L8_1, L9_1)
    end
  else
    L5_1 = L2_1
    L6_1 = "LootingServer:LateUpdate character is invalid"
    L5_1(L6_1)
  end
  ::lbl_118::
end

-- Original source =?, lines 339-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:MarkNeedReloadAllItems]
LootingServer.MarkNeedReloadAllItems = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "LootingServer:MarkNeedReloadAllItems"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1._bNeedReloadAllItems = true
  L3_1 = A0_1
  L2_1 = A0_1.MarkAllCmdReverted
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

-- Original source =?, lines 346-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:HasFetchPlayerItems]
LootingServer.HasFetchPlayerItems = function(A0_1)
  local L1_1
  L1_1 = A0_1._bHasFetchedPlayerItems
  return L1_1
end

-- Original source =?, lines 351-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:CheckServerEnabled]
LootingServer.CheckServerEnabled = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = bIsInCollectionRoom
  if L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.Game
  if L1_1 ~= L2_1 then
    L2_1 = _UPVALUE1_.EGameFlowStageType
    L2_1 = L2_1.LobbyToGame
    if L1_1 ~= L2_1 then
      L2_1 = _UPVALUE1_.EGameFlowStageType
      L2_1 = L2_1.GameSettlement
      if L1_1 ~= L2_1 then
        L2_1 = false
        return L2_1
      end
    end
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.IsInTDMMode
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:AddMoveCmdCache]
LootingServer.AddMoveCmdCache = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1._cacheRecentMoveCmds
  L3_1 = A1_1.gid
  L2_1[L3_1] = A1_1
end

-- Original source =?, lines 379-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetMoveCmdCache]
LootingServer.GetMoveCmdCache = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._cacheRecentMoveCmds
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 384-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:RemoveMoveCmdCache]
LootingServer.RemoveMoveCmdCache = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1._cacheRecentMoveCmds
  L2_1 = L2_1[A1_1]
  if L2_1 then
    L2_1 = A0_1._cacheRecentMoveCmds
    L2_1 = L2_1[A1_1]
    L3_1 = Timer
    L3_1 = L3_1.CancelDelay
    L4_1 = L2_1.timeoutTimer
    L3_1(L4_1)
    L3_1 = A0_1._cacheRecentMoveCmds
    L3_1[A1_1] = nil
    return L2_1
  else
    L2_1 = nil
    return L2_1
  end
end

-- Original source =?, lines 395-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:RemoveAllMoveCmdCaches]
LootingServer.RemoveAllMoveCmdCaches = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._cacheRecentMoveCmds
  L2_1 = {}
  A0_1._cacheRecentMoveCmds = L2_1
  return L1_1
end

-- Original source =?, lines 402-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:CheckItemIsWaitingDS]
LootingServer.CheckItemIsWaitingDS = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = pairs
  L3_1 = A0_1._cacheRecentMoveCmds
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.item
    if L7_1 then
      L7_1 = L6_1.item
      L7_1 = L7_1.gid
      L8_1 = A1_1.gid
      if L7_1 == L8_1 then
        L7_1 = L6_1.bIsTimeOut
        if not L7_1 then
          L7_1 = true
          return L7_1
        end
      end
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 413-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetItemDataByGid]
LootingServer.GetItemDataByGid = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = {}
  L4_1 = A0_1
  L3_1 = A0_1.GetSelfSlotGroup
  L3_1 = L3_1(L4_1)
  L4_1 = ESlotGroup
  L4_1 = L4_1.Nearby
  L5_1 = ESlotGroup
  L5_1 = L5_1.DeadBody
  L2_1[1] = L3_1
  L2_1[2] = L4_1
  L2_1[3] = L5_1
  L3_1 = nil
  L4_1 = ipairs
  L5_1 = L2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = Server
    L9_1 = L9_1.InventoryServer
    L10_1 = L9_1
    L9_1 = L9_1.GetItemByGid
    L11_1 = A1_1
    L12_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1, L12_1)
    L3_1 = L9_1
    if L3_1 then
      return L3_1
    end
  end
  L4_1 = nil
  return L4_1
end

-- Original source =?, lines 430-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:FetchPlayerItems].<upvalue:(*no name)>
LootingServer.FetchPlayerItems = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.AttachPosition
    L8_1 = L1_1[L7_1]
    if not L8_1 then
      L8_1 = {}
    end
    L1_1[L7_1] = L8_1
    L8_1 = table
    L8_1 = L8_1.insert
    L9_1 = L1_1[L7_1]
    L10_1 = L6_1
    L8_1(L9_1, L10_1)
  end
  L2_1 = {}
  L3_1 = pairs
  L4_1 = L1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = table
    L8_1 = L8_1.insert
    L9_1 = L2_1
    L10_1 = L6_1
    L8_1(L9_1, L10_1)
  end
  L3_1 = table
  L3_1 = L3_1.sort
  L4_1 = L2_1
  L3_1(L4_1)
  L3_1 = L1_1
  L4_1 = L2_1
  return L3_1, L4_1
end

-- Original source =?, lines 448-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:InitPickupDatas]
LootingServer.InitPickupDatas = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = EGamePickupType
  L3_1 = L3_1.NearbyPickups
  if A1_1 == L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.InitNearbyPickupData
    L5_1 = A2_1
    L3_1(L4_1, L5_1)
  else
    L3_1 = EGamePickupType
    L3_1 = L3_1.SceneBox
    if A1_1 == L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1.InitPickupBoxData_SceneBox
      L5_1 = A2_1[1]
      L3_1(L4_1, L5_1)
    else
      L3_1 = EGamePickupType
      L3_1 = L3_1.DropContainer
      if A1_1 == L3_1 then
        L4_1 = A0_1
        L3_1 = A0_1.InitPickupBoxData_DropContainer
        L5_1 = A2_1[1]
        L3_1(L4_1, L5_1)
      else
        L3_1 = EGamePickupType
        L3_1 = L3_1.NearbyDeadBody
        if A1_1 == L3_1 then
          L4_1 = A0_1
          L3_1 = A0_1.InitDeadbodyData
          L5_1 = A2_1[1]
          L3_1(L4_1, L5_1)
        end
      end
    end
  end
end

-- Original source =?, lines 460-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:InitDeadbodyData]
LootingServer.InitDeadbodyData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = {}
  L4_1 = A1_1
  L3_1 = A1_1.GetSubPickups
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1 = L3_1
  L3_1 = ipairs
  L4_1 = DeadbodySlotTypes
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = Server
    L8_1 = L8_1.InventoryServer
    L9_1 = L8_1
    L8_1 = L8_1.GetSlot
    L10_1 = L7_1
    L11_1 = ESlotGroup
    L11_1 = L11_1.DeadBody
    L8_1 = L8_1(L9_1, L10_1, L11_1)
    L10_1 = L8_1
    L9_1 = L8_1.ClearItems
    L9_1(L10_1)
    L9_1 = A1_1.LootBoxRepData
    L9_1 = L9_1.SpaceRepData
    L9_1 = #L9_1
    if L9_1 == 0 then
      L9_1 = ESlotType
      L9_1 = L9_1.ChestHangingContainer
      if L7_1 ~= L9_1 then
        L9_1 = ESlotType
        L9_1 = L9_1.BagContainer
        if L7_1 ~= L9_1 then
          goto lbl_35
        end
      end
      L10_1 = A0_1
      L9_1 = A0_1._HideSlot
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
    end
    ::lbl_35::
  end
  L4_1 = A0_1
  L3_1 = A0_1._InitTargetSpace
  L5_1 = A1_1.LootBoxRepData
  L5_1 = L5_1.SpaceRepData
  L6_1 = ESlotGroup
  L6_1 = L6_1.DeadBody
  L3_1(L4_1, L5_1, L6_1)
  L4_1 = A0_1
  L3_1 = A0_1.FetchItemsInDeadbody
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = ipairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = _UPVALUE1_.PreLoadItemIcon
    L10_1 = L8_1
    L9_1(L10_1)
  end
  L4_1 = false
  L5_1 = _UPVALUE2_.GetObjectUniqueID
  L6_1 = A1_1
  L5_1 = L5_1(L6_1)
  L6_1 = A0_1._lastSearchLootObj
  L7_1 = EGamePickupType
  L7_1 = L7_1.NearbyDeadBody
  L6_1 = L6_1[L7_1]
  if L5_1 ~= L6_1 then
    L6_1 = A0_1._lastSearchLootObj
    L7_1 = EGamePickupType
    L7_1 = L7_1.NearbyDeadBody
    L6_1[L7_1] = L5_1
    L4_1 = true
  end
  L6_1 = A0_1.Events
  L6_1 = L6_1.evtLootObjInitData
  L7_1 = L6_1
  L6_1 = L6_1.Invoke
  L8_1 = EGamePickupType
  L8_1 = L8_1.NearbyDeadBody
  L9_1 = L4_1
  L6_1(L7_1, L8_1, L9_1)
end

-- Original source =?, lines 491-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:InitNearbyPickupData]
LootingServer.InitNearbyPickupData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSlot
  L4_1 = ESlotType
  L4_1 = L4_1.NearbyPickups
  L5_1 = ESlotGroup
  L5_1 = L5_1.Nearby
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L4_1 = L2_1
  L3_1 = L2_1.ResetSlot
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._PreProcessNearbySlot
  L3_1(L4_1)
  L3_1 = {}
  A0_1._nearbyPickupMapping = L3_1
  L3_1 = {}
  if A1_1 then
    L5_1 = A0_1
    L4_1 = A0_1.FetchItemsFromNearbyPickups
    L6_1 = A1_1
    L4_1 = L4_1(L5_1, L6_1)
    L3_1 = L4_1
    L4_1 = pairs
    L5_1 = L3_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE1_.PreLoadItemIcon
      L10_1 = L8_1
      L9_1(L10_1)
    end
    L4_1 = pairs
    L5_1 = A1_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = isvalid
      L10_1 = L8_1
      L9_1 = L9_1(L10_1)
      if L9_1 then
        L10_1 = L8_1
        L9_1 = L8_1.GetPickupItemInfo
        L9_1 = L9_1(L10_1)
        L11_1 = L9_1
        L10_1 = L9_1.GetGID
        L10_1 = L10_1(L11_1)
        if L10_1 ~= 0 then
          L10_1 = A0_1._nearbyPickupMapping
          L12_1 = L9_1
          L11_1 = L9_1.GetGID
          L11_1 = L11_1(L12_1)
          L10_1[L11_1] = L8_1
        end
      end
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1._PostProcessNearbySlot
  L4_1(L5_1)
  return L3_1
end

-- Original source =?, lines 519-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:InitPickupBoxData_SceneBox]
LootingServer.InitPickupBoxData_SceneBox = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSlot
  L4_1 = ESlotType
  L4_1 = L4_1.NearbyContainer
  L5_1 = ESlotGroup
  L5_1 = L5_1.Nearby
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L4_1 = L2_1
  L3_1 = L2_1.ClearItems
  L3_1(L4_1)
  L3_1 = A1_1.LootBoxRepData
  L3_1 = L3_1.SpaceRepData
  L3_1 = #L3_1
  if L3_1 == 0 then
    L4_1 = A0_1
    L3_1 = A0_1._HideSlot
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
  end
  L3_1 = A1_1.LootBoxRepData
  L3_1 = L3_1.SpaceRepData
  L5_1 = A0_1
  L4_1 = A0_1._InitTargetSpace
  L6_1 = L3_1
  L7_1 = ESlotGroup
  L7_1 = L7_1.Nearby
  L4_1(L5_1, L6_1, L7_1)
  L5_1 = A0_1
  L4_1 = A0_1.FetchItemsInPickupBox
  L6_1 = A1_1
  L7_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = ipairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = _UPVALUE1_.PreLoadItemIcon
    L11_1 = L9_1
    L10_1(L11_1)
  end
  L5_1 = false
  L6_1 = _UPVALUE2_.GetObjectUniqueID
  L7_1 = A1_1
  L6_1 = L6_1(L7_1)
  L7_1 = A0_1._lastSearchLootObj
  L8_1 = EGamePickupType
  L8_1 = L8_1.SceneBox
  L7_1 = L7_1[L8_1]
  if L6_1 ~= L7_1 then
    L7_1 = A0_1._lastSearchLootObj
    L8_1 = EGamePickupType
    L8_1 = L8_1.SceneBox
    L7_1[L8_1] = L6_1
    L5_1 = true
  end
  L7_1 = A0_1.Events
  L7_1 = L7_1.evtLootObjInitData
  L8_1 = L7_1
  L7_1 = L7_1.Invoke
  L9_1 = EGamePickupType
  L9_1 = L9_1.SceneBox
  L10_1 = L5_1
  L7_1(L8_1, L9_1, L10_1)
end

-- Original source =?, lines 544-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetSlotTypeByDropContainer]
LootingServer.GetSlotTypeByDropContainer = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = tonumber
  L3_1 = A1_1.InventoryIdName
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.GetSubTypeById
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L4_1 = EEquipmentTypeToSlotType
  L4_1 = L4_1[L3_1]
  return L4_1
end

-- Original source =?, lines 550-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetDropContainerSlot]
LootingServer.GetDropContainerSlot = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1
  L1_1 = A0_1.GetCurrentInteractingBox
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.GetSlotTypeByDropContainer
    L4_1 = L1_1
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L3_1 = L2_1 * 1000
      L3_1 = L3_1 + 1
      L4_1 = Server
      L4_1 = L4_1.InventoryServer
      L5_1 = L4_1
      L4_1 = L4_1.GetSlot
      L6_1 = L3_1
      L7_1 = ESlotGroup
      L7_1 = L7_1.Nearby
      L4_1 = L4_1(L5_1, L6_1, L7_1)
      return L4_1
    end
  end
end

-- Original source =?, lines 562-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:InitPickupBoxData_DropContainer]
LootingServer.InitPickupBoxData_DropContainer = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = 0
  L3_1 = 0
  L5_1 = A0_1
  L4_1 = A0_1.GetSlotTypeByDropContainer
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  L2_1 = L4_1
  L4_1 = L2_1 * 1000
  L3_1 = L4_1 + 1
  L4_1 = Server
  L4_1 = L4_1.InventoryServer
  L5_1 = L4_1
  L4_1 = L4_1.GetSlot
  L6_1 = L2_1
  L7_1 = ESlotGroup
  L7_1 = L7_1.Nearby
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L6_1 = L4_1
  L5_1 = L4_1.ClearItems
  L5_1(L6_1)
  L5_1 = Server
  L5_1 = L5_1.InventoryServer
  L6_1 = L5_1
  L5_1 = L5_1.GetSlot
  L7_1 = L3_1
  L8_1 = ESlotGroup
  L8_1 = L8_1.Nearby
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L7_1 = L5_1
  L6_1 = L5_1.ClearItems
  L6_1(L7_1)
  L6_1 = A1_1.LootBoxRepData
  L6_1 = L6_1.SpaceRepData
  L6_1 = #L6_1
  if L6_1 == 0 then
    L7_1 = A0_1
    L6_1 = A0_1._HideSlot
    L8_1 = L5_1
    L6_1(L7_1, L8_1)
  end
  L6_1 = A1_1.LootBoxRepData
  L6_1 = L6_1.SpaceRepData
  L8_1 = A0_1
  L7_1 = A0_1._InitTargetSpace
  L9_1 = L6_1
  L10_1 = ESlotGroup
  L10_1 = L10_1.Nearby
  L7_1(L8_1, L9_1, L10_1)
  L8_1 = A0_1
  L7_1 = A0_1.FetchItemsInPickupBox
  L9_1 = A1_1
  L10_1 = L4_1
  L11_1 = true
  L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
  L8_1 = ipairs
  L9_1 = L7_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = _UPVALUE1_.PreLoadItemIcon
    L14_1 = L12_1
    L13_1(L14_1)
  end
  L8_1 = false
  L9_1 = _UPVALUE2_.GetObjectUniqueID
  L10_1 = A1_1
  L9_1 = L9_1(L10_1)
  L10_1 = A0_1._lastSearchLootObj
  L11_1 = EGamePickupType
  L11_1 = L11_1.SceneBox
  L10_1 = L10_1[L11_1]
  if L9_1 ~= L10_1 then
    L10_1 = A0_1._lastSearchLootObj
    L11_1 = EGamePickupType
    L11_1 = L11_1.SceneBox
    L10_1[L11_1] = L9_1
    L8_1 = true
  end
  L10_1 = A0_1.Events
  L10_1 = L10_1.evtLootObjInitData
  L11_1 = L10_1
  L10_1 = L10_1.Invoke
  L12_1 = EGamePickupType
  L12_1 = L12_1.DropContainer
  L10_1(L11_1, L12_1)
end

-- Original source =?, lines 596-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:FetchItemsInDeadbody]
LootingServer.FetchItemsInDeadbody = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = {}
  L3_1 = isvalid
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = {}
    L5_1 = A1_1
    L4_1 = A1_1.GetSubPickups
    L6_1 = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    L3_1 = L4_1
    L4_1 = {}
    L5_1 = pairs
    L6_1 = L3_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = table
      L10_1 = L10_1.contains
      L11_1 = DeadbodySlotTypes
      L12_1 = L9_1.AttachPosition
      L10_1 = L10_1(L11_1, L12_1)
      if L10_1 then
        L10_1 = table
        L10_1 = L10_1.insert
        L11_1 = L4_1
        L12_1 = L9_1
        L10_1(L11_1, L12_1)
      end
    end
    L3_1 = L4_1
    L6_1 = A0_1
    L5_1 = A0_1.IsUsingFastArrayReplication
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L6_1 = A0_1
      L5_1 = A0_1.SyncItemsBeforeFetch
      L7_1 = L3_1
      L8_1 = ESlotGroup
      L8_1 = L8_1.DeadBody
      L5_1(L6_1, L7_1, L8_1)
    end
    L5_1 = pairs
    L6_1 = L3_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = Server
      L10_1 = L10_1.InventoryServer
      L11_1 = L10_1
      L10_1 = L10_1.GetSlot
      L12_1 = L9_1.AttachPosition
      L13_1 = ESlotGroup
      L13_1 = L13_1.DeadBody
      L10_1 = L10_1(L11_1, L12_1, L13_1)
      L12_1 = A0_1
      L11_1 = A0_1.CreateItemData
      L13_1 = L9_1
      L14_1 = L10_1
      L11_1 = L11_1(L12_1, L13_1, L14_1)
      if L11_1 then
        L12_1 = table
        L12_1 = L12_1.insert
        L13_1 = L2_1
        L14_1 = L11_1
        L12_1(L13_1, L14_1)
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 623-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:FetchItemsInPickupBox]
LootingServer.FetchItemsInPickupBox = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L4_1 = setdefault
  L5_1 = A3_1
  L6_1 = false
  L4_1 = L4_1(L5_1, L6_1)
  A3_1 = L4_1
  L4_1 = {}
  L5_1 = isvalid
  L6_1 = A1_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L5_1 = nil
    L6_1 = {}
    if A3_1 then
      L8_1 = A1_1
      L7_1 = A1_1.GetPickupItemInfo
      L7_1 = L7_1(L8_1)
      L5_1 = L7_1
      if L5_1 then
        L7_1 = table
        L7_1 = L7_1.insert
        L8_1 = L6_1
        L9_1 = L5_1
        L7_1(L8_1, L9_1)
      end
    end
    L8_1 = A1_1
    L7_1 = A1_1.GetSubPickups
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    L6_1 = L7_1
    L8_1 = A0_1
    L7_1 = A0_1.IsUsingFastArrayReplication
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L8_1 = A0_1
      L7_1 = A0_1.SyncItemsBeforeFetch
      L9_1 = L6_1
      L10_1 = ESlotGroup
      L10_1 = L10_1.Nearby
      L7_1(L8_1, L9_1, L10_1)
    end
    if A3_1 then
      if L5_1 then
        L8_1 = A0_1
        L7_1 = A0_1.CreateItemData
        L9_1 = L5_1
        L10_1 = A2_1
        L7_1 = L7_1(L8_1, L9_1, L10_1)
        if L7_1 then
          L8_1 = table
          L8_1 = L8_1.insert
          L9_1 = L4_1
          L10_1 = L7_1
          L8_1(L9_1, L10_1)
        end
      end
      L8_1 = A2_1
      L7_1 = A2_1.GetContainerSlot
      L7_1 = L7_1(L8_1)
      A2_1 = L7_1
    end
    L7_1 = pairs
    L8_1 = L6_1
    L7_1, L8_1, L9_1 = L7_1(L8_1)
    for L10_1, L11_1 in L7_1, L8_1, L9_1 do
      if L5_1 ~= nil then
        L12_1 = L11_1.ItemGid
        L13_1 = L5_1.ItemGid
        if L12_1 == L13_1 then
          goto lbl_78
        end
      end
      L13_1 = A0_1
      L12_1 = A0_1.CreateItemData
      L14_1 = L11_1
      L15_1 = A2_1
      L12_1 = L12_1(L13_1, L14_1, L15_1)
      if L12_1 then
        L13_1 = table
        L13_1 = L13_1.insert
        L14_1 = L4_1
        L15_1 = L12_1
        L13_1(L14_1, L15_1)
      end
      ::lbl_78::
    end
  end
  return L4_1
end

-- Original source =?, lines 664-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:FetchPlayerItems]
LootingServer.FetchPlayerItems__L664_736 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = true
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L3_1 = A0_1
  L2_1 = A0_1.CheckServerEnabled
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_
  L3_1 = "LootingServer:FetchPlayerItems"
  L2_1(L3_1)
  L2_1 = nil
  L3_1 = Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.IsInOBMode
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = Facade
    L3_1 = L3_1.GameFlowManager
    L4_1 = L3_1
    L3_1 = L3_1.GetOBInvMgr
    L3_1 = L3_1(L4_1)
    L2_1 = L3_1
  else
    L4_1 = A0_1
    L3_1 = A0_1.GetCharacterInventoryMgr
    L3_1 = L3_1(L4_1)
    L2_1 = L3_1
  end
  L3_1 = iscppvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "LootingServer:FetchPlayerItems inventoryMgr is not valid"
    L3_1(L4_1)
    return
  end
  A0_1._bHasFetchedPlayerItems = true
  L3_1 = pairs
  L5_1 = A0_1
  L4_1 = A0_1.GetInGameSlotTypes
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L4_1(L5_1)
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = Server
    L8_1 = L8_1.InventoryServer
    L9_1 = L8_1
    L8_1 = L8_1.GetSlot
    L10_1 = L7_1
    L12_1 = A0_1
    L11_1 = A0_1.GetSelfSlotGroup
    L11_1, L12_1 = L11_1(L12_1)
    L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1)
    if L8_1 then
      L10_1 = L8_1
      L9_1 = L8_1.ResetSlot
      L9_1(L10_1)
    end
  end
  L3_1 = {}
  L4_1 = Facade
  L4_1 = L4_1.GameFlowManager
  L5_1 = L4_1
  L4_1 = L4_1.IsInOBMode
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = L2_1.InventoryItemArray
    L3_1 = L4_1.Items
  else
    L5_1 = L2_1
    L4_1 = L2_1.GetAllInventory
    L6_1 = L3_1
    L7_1 = false
    L4_1 = L4_1(L5_1, L6_1, L7_1)
    L3_1 = L4_1
  end
  L4_1 = _UPVALUE1_
  L5_1 = "LootingServer:FetchPlayerItems num="
  L6_1 = #L3_1
  L4_1(L5_1, L6_1)
  L4_1 = ItemSlot
  L4_1.bUseErrorLog = true

  function L4_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
    L0_2 = nil
    L1_2 = Facade
    L1_2 = L1_2.GameFlowManager
    L2_2 = L1_2
    L1_2 = L1_2.IsInOBMode
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = _UPVALUE1_.InventoryRepData
      L0_2 = L1_2.SpaceRepData
    else
      L1_2 = _UPVALUE1_.RepData
      L0_2 = L1_2.SpaceRepData
    end
    L1_2 = A0_1
    L2_2 = L1_2
    L1_2 = L1_2._InitTargetSpace
    L3_2 = L0_2
    L4_2 = A0_1
    L5_2 = L4_2
    L4_2 = L4_2.GetSelfSlotGroup
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L4_2(L5_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L1_2 = _UPVALUE3_
    L2_2 = _UPVALUE4_
    L1_2, L2_2 = L1_2(L2_2)
    L3_2 = pairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L1_2[L7_2]
      if L8_2 then
        L9_2 = Server
        L9_2 = L9_2.InventoryServer
        L10_2 = L9_2
        L9_2 = L9_2.GetSlot
        L11_2 = L7_2
        L12_2 = A0_1
        L13_2 = L12_2
        L12_2 = L12_2.GetSelfSlotGroup
        L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L12_2(L13_2)
        L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
        L10_2 = ipairs
        L11_2 = L8_2
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          L15_2 = A0_1
          L16_2 = L15_2
          L15_2 = L15_2.CreateItemData
          L17_2 = L14_2
          L18_2 = L9_2
          L15_2 = L15_2(L16_2, L17_2, L18_2)
          if L15_2 then
            L16_2 = _UPVALUE5_.PreLoadItemIcon
            L17_2 = L15_2
            L16_2(L17_2)
          end
          L16_2 = ESlotType
          L16_2 = L16_2.KeyChain
          if L7_2 == L16_2 then
            L16_2 = Server
            L16_2 = L16_2.InventoryServer
            L17_2 = L16_2
            L16_2 = L16_2.GetRefContainerSlot
            L18_2 = L9_2
            L16_2 = L16_2(L17_2, L18_2)
            L18_2 = L16_2
            L17_2 = L16_2.InitKeyChainStructFromItemInfo
            L19_2 = L14_2
            L17_2(L18_2, L19_2)
          end
        end
      end
    end
  end

  L5_1 = trycall
  L6_1 = L4_1
  L5_1(L6_1)
  L5_1 = ItemSlot
  L5_1.bUseErrorLog = false
  L5_1 = A0_1.Events
  L5_1 = L5_1.evtPlayerItemsFetched
  L6_1 = L5_1
  L5_1 = L5_1.Invoke
  L7_1 = A1_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 738-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:SetHasFetchedPlayerItems]
LootingServer.SetHasFetchedPlayerItems = function(A0_1, A1_1)
  local L2_1
  L2_1 = A1_1 or nil
  if not A1_1 then
    L2_1 = false
  end
  A0_1._bHasFetchedPlayerItems = L2_1
end

-- Original source =?, lines 742-750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:ServerCheckFrequentDataUpdated]
LootingServer.ServerCheckFrequentDataUpdated = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GetCharacterInventoryMgr
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = isvalid
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L3_1 = L1_1
  L2_1 = L1_1.ServerCheckFrequentDataUpdated
  L2_1(L3_1)
end

-- Original source =?, lines 778-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:SyncItemsBeforeFetch]
LootingServer.SyncItemsBeforeFetch = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L3_1 = {}
  L4_1 = ipairs
  L5_1 = A1_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L10_1 = A0_1
    L9_1 = A0_1.GetItemDataByGid
    L11_1 = L8_1.ItemGid
    L9_1 = L9_1(L10_1, L11_1)
    L10_1 = L8_1.ItemGid
    if L10_1 ~= 0 and L9_1 then
      L10_1 = L9_1.InSlot
      if L10_1 then
        L10_1 = L9_1.InSlot
        L11_1 = L10_1
        L10_1 = L10_1.GetSlotGroup
        L10_1 = L10_1(L11_1)
        if L10_1 ~= A2_1 then
          L11_1 = A0_1
          L10_1 = A0_1.GetItemInfoModifyState
          L12_1 = L8_1
          L13_1 = L9_1
          L10_1 = L10_1(L11_1, L12_1, L13_1)
          L11_1 = _UPVALUE1_.OutOfDate
          if L10_1 ~= L11_1 then
            L11_1 = A0_1
            L10_1 = A0_1.GetChangeType
            L12_1 = L9_1
            L13_1 = L8_1
            L14_1 = A2_1
            L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
            L11_1 = PropChangeType
            L11_1 = L11_1.PropChangeNone
            if L10_1 ~= L11_1 then
              L12_1 = A0_1
              L11_1 = A0_1._ObtainPropChange
              L13_1 = L10_1
              L14_1 = L9_1
              L15_1 = L8_1
              L16_1 = A2_1
              L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
              L12_1 = table
              L12_1 = L12_1.insert
              L13_1 = L3_1
              L14_1 = L11_1
              L12_1(L13_1, L14_1)
            end
          else
            L10_1 = _UPVALUE2_
            L11_1 = string
            L11_1 = L11_1.format
            L12_1 = "LootingServer:SyncItemsBeforeFetch forbidden because item=(gid=%d name=%s) has more advanced version in slotGroup=%d than slotGroup=%d"
            L13_1 = L9_1.gid
            L14_1 = L9_1.name
            L15_1 = L9_1.InSlot
            L16_1 = L15_1
            L15_1 = L15_1.GetSlotGroup
            L15_1 = L15_1(L16_1)
            L16_1 = A2_1
            L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
            L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
          end
        end
      end
    end
  end
  L4_1 = #L3_1
  if 0 < L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1._ProcessPropChangeList
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    L4_1 = ipairs
    L5_1 = L3_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L10_1 = A0_1
      L9_1 = A0_1._FreePropChange
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
    end
  end
end

-- Original source =?, lines 803-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:FetchItemsFromNearbyPickups]
LootingServer.FetchItemsFromNearbyPickups = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = isvalid
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 then
      L9_1 = L7_1
      L8_1 = L7_1.GetPickupItemInfo
      L8_1 = L8_1(L9_1)
      L10_1 = L8_1
      L9_1 = L8_1.GetGID
      L9_1 = L9_1(L10_1)
      if L9_1 ~= 0 then
        L9_1 = table
        L9_1 = L9_1.insert
        L10_1 = L2_1
        L11_1 = L8_1
        L9_1(L10_1, L11_1)
      end
    end
  end
  L4_1 = A0_1
  L3_1 = A0_1.IsUsingFastArrayReplication
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.SyncItemsBeforeFetch
    L5_1 = L2_1
    L6_1 = ESlotGroup
    L6_1 = L6_1.Nearby
    L3_1(L4_1, L5_1, L6_1)
  end
  L3_1 = {}
  L4_1 = Server
  L4_1 = L4_1.InventoryServer
  L5_1 = L4_1
  L4_1 = L4_1.GetSlot
  L6_1 = ESlotType
  L6_1 = L6_1.NearbyPickups
  L7_1 = ESlotGroup
  L7_1 = L7_1.Nearby
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = pairs
  L6_1 = L2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L11_1 = A0_1
    L10_1 = A0_1.CreateItemData
    L12_1 = L9_1
    L13_1 = L4_1
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    if L10_1 then
      L11_1 = table
      L11_1 = L11_1.insert
      L12_1 = L3_1
      L13_1 = L10_1
      L11_1(L12_1, L13_1)
    end
  end
  return L3_1
end

-- Original source =?, lines 831-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetTotalPrice]
LootingServer.GetTotalPrice = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = 0
  L2_1 = pairs
  L4_1 = A0_1
  L3_1 = A0_1.GetVisibleSlotTypes
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L3_1(L4_1)
  L2_1, L3_1, L4_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = Server
    L7_1 = L7_1.InventoryServer
    L8_1 = L7_1
    L7_1 = L7_1.GetSlot
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 then
      L8_1 = ipairs
      L10_1 = L7_1
      L9_1 = L7_1.GetItems_RefConst
      L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L9_1(L10_1)
      L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
      for L11_1, L12_1 in L8_1, L9_1, L10_1 do
        L14_1 = L12_1
        L13_1 = L12_1.GetTotalSellPrice
        L13_1 = L13_1(L14_1)
        L1_1 = L1_1 + L13_1
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 844-846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetAutoSortSpace]
LootingServer.GetAutoSortSpace = function(A0_1)
  local L1_1
  L1_1 = A0_1._bAutoSortSpace
  return L1_1
end

-- Original source =?, lines 847-849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:SetAutoSortSpace]
LootingServer.SetAutoSortSpace = function(A0_1, A1_1)
  A0_1._bAutoSortSpace = A1_1
end

-- Original source =?, lines 851-898.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:SetPlayerLootingState]
LootingServer.SetPlayerLootingState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCharacter
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = _UPVALUE1_
    L3_1 = L3_1()
    L4_1 = A0_1._currentCmdGid
    L4_1 = L4_1 + 1
    A0_1._currentCmdGid = L4_1
    L4_1 = A0_1._currentCmdGid
    L3_1.CmdGid = L4_1
    L3_1.LootingState = A1_1
    L5_1 = A0_1
    L4_1 = A0_1.GetCurrentInteractingBox
    L4_1 = L4_1(L5_1)
    L5_1 = isvalid
    L6_1 = L4_1
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L3_1.LootContainer = L4_1
    else
      L5_1 = _UPVALUE2_
      L6_1 = L5_1
      L5_1 = L5_1.Get
      L5_1 = L5_1(L6_1)
      L6_1 = L5_1
      L5_1 = L5_1.GetGPCharacterInventoryMgr
      L5_1 = L5_1(L6_1)
      L3_1.LootContainer = L5_1
    end
    L6_1 = A0_1
    L5_1 = A0_1.GetCurrentInteractorType
    L5_1 = L5_1(L6_1)
    L6_1 = EGamePickupType
    L6_1 = L6_1.NearbyPickups
    if L5_1 == L6_1 then
      L3_1.bIsInteractingWithPickups = true
    else
      L3_1.bIsInteractingWithPickups = false
    end
    L5_1 = A0_1.highValueItemGid
    L3_1.HighValueItemGid = L5_1
    L5_1 = A0_1.bInspectFootball
    if L5_1 then
      L5_1 = A0_1.bSpecialInspect
      if L5_1 then
        L3_1.bIsFootballGate = true
      else
        L3_1.bIsFootballInspect = true
      end
    else
      L5_1 = A0_1.bSpecialInspect
      L3_1.bIsSpecialInspect = L5_1
    end
    L5_1 = A0_1.bPlayPoker
    if L5_1 then
      L3_1.bIsPlayPoker = true
    end
    L6_1 = A0_1
    L5_1 = A0_1.IsAllowOutGameTeammatesOBInventory
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = _UPVALUE3_.Allow
      if L5_1 then
        goto lbl_65
      end
    end
    L5_1 = _UPVALUE3_.NotAllow
    ::lbl_65::
    L3_1.AllowOutGameTeammatesOBInventory = L5_1
    L5_1 = _UPVALUE4_
    L6_1 = "LootingServer:SetPlayerLootingState"
    L8_1 = L3_1
    L7_1 = L3_1.ToString
    L7_1, L8_1 = L7_1(L8_1)
    L5_1(L6_1, L7_1, L8_1)
    L6_1 = L2_1
    L5_1 = L2_1.RequestSetIsLooting
    L7_1 = L3_1
    L5_1(L6_1, L7_1)
    L6_1 = A0_1
    L5_1 = A0_1.CancelOpenBagTimeoutTimer
    L5_1(L6_1)
    L5_1 = isvalid
    L6_1 = L4_1
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = _UPVALUE5_.EPlayerLootingState_None
      if A1_1 ~= L5_1 then
        L5_1 = Timer
        L5_1 = L5_1.DelayCall
        L6_1 = 3
        
        function L7_1()
          local L0_2, L1_2, L2_2
          L0_2 = LuaGlobalEvents
          L0_2 = L0_2.evtServerShowTip
          L1_2 = L0_2
          L0_2 = L0_2.Invoke
          L2_2 = ServerTipCode
          L2_2 = L2_2.LootBadNetwork
          L0_2(L1_2, L2_2)
        end
        
        L5_1 = L5_1(L6_1, L7_1)
        A0_1._openBagTimeoutTimer = L5_1
      end
    end
    L5_1 = A0_1.USE_DELAY_RELOAD_CONTAINER
    if L5_1 then
      L5_1 = _UPVALUE5_.EPlayerLootingState_None
      if A1_1 == L5_1 then
        A0_1._needReloadContainerGid = nil
      end
    end
  end
end

-- Original source =?, lines 900-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:ServerNotifySwitchFromLoot2BagView]
LootingServer.ServerNotifySwitchFromLoot2BagView = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GetCharacterInventoryMgr
  L1_1 = L1_1(L2_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L1_1
    L2_1 = L1_1.ServerNotifySwitchFromLoot2BagView
    L2_1(L3_1)
  end
end

-- Original source =?, lines 907-910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:CancelOpenBagTimeoutTimer]
LootingServer.CancelOpenBagTimeoutTimer = function(A0_1)
  local L1_1, L2_1
  L1_1 = Timer
  L1_1 = L1_1.CancelDelay
  L2_1 = A0_1._openBagTimeoutTimer
  L1_1(L2_1)
  A0_1._openBagTimeoutTimer = nil
end

-- Original source =?, lines 912-918.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:OnNotifyLootingState]
LootingServer.OnNotifyLootingState = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1
  L3_1 = A0_1._currentCmdGid
  if A1_1 == L3_1 then
    L3_1 = EPlayerLootingState_None
    if A2_1 ~= L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1.CancelOpenBagTimeoutTimer
      L3_1(L4_1)
    end
  end
end

-- Original source =?, lines 922-926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetCurrentNearbyPickupByGID]
LootingServer.GetCurrentNearbyPickupByGID = function(A0_1, A1_1)
  local L2_1, L3_1
  if A1_1 then
    L2_1 = A0_1._nearbyPickupMapping
    if L2_1 then
      L2_1 = isvalid
      L3_1 = A0_1._nearbyPickupMapping
      L3_1 = L3_1[A1_1]
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = A0_1._nearbyPickupMapping
        L2_1 = L2_1[A1_1]
        return L2_1
      end
    end
  end
end

-- Original source =?, lines 928-931.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:CheckIsCurrencyGID]
LootingServer.CheckIsCurrencyGID = function(A0_1, A1_1)
  local L2_1, L3_1
  L3_1 = A0_1
  L2_1 = A0_1.GetCurrentInteractingBox
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L2_1.CurrencyGID
  end
  L3_1 = L3_1 == A1_1 or L3_1
  return L3_1
end

-- Original source =?, lines 933-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetCurrentInteractingBox]
LootingServer.GetCurrentInteractingBox = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GetCurrentSelectorData
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = nil
    return L2_1
  end
  L2_1 = L1_1.type
  L3_1 = EGamePickupType
  L3_1 = L3_1.SceneBox
  if L2_1 ~= L3_1 then
    L2_1 = L1_1.type
    L3_1 = EGamePickupType
    L3_1 = L3_1.NearbyDeadBody
    if L2_1 ~= L3_1 then
      L2_1 = L1_1.type
      L3_1 = EGamePickupType
      L3_1 = L3_1.DropContainer
      if L2_1 ~= L3_1 then
        goto lbl_35
      end
    end
  end
  L2_1 = L1_1.interactors
  L2_1 = #L2_1
  if 1 <= L2_1 then
    L2_1 = isvalid
    L3_1 = L1_1.interactors
    L3_1 = L3_1[1]
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = L1_1.interactors
      L2_1 = L2_1[1]
      return L2_1
    end
  end
  ::lbl_35::
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 948-952.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetCurrentInteractorType]
LootingServer.GetCurrentInteractorType = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.GetCurrentSelectorData
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = nil
    return L2_1
  end
  L2_1 = L1_1.type
  return L2_1
end

-- Original source =?, lines 955-957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetCurrentSelectorData]
LootingServer.GetCurrentSelectorData = function(A0_1)
  local L1_1
  L1_1 = A0_1._currentSelectorData
  return L1_1
end

-- Original source =?, lines 959-967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:SetCurrentSelectorData]
LootingServer.SetCurrentSelectorData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "LootingServer:SetCurrentSelectorData type="
  L4_1 = A1_1 or L4_1
  if A1_1 then
    L4_1 = A1_1.type
  end
  L2_1(L3_1, L4_1)
  A0_1._currentSelectorData = A1_1
  if A1_1 then
    L2_1 = A1_1.interactors
    if L2_1 then
      L2_1 = _UPVALUE1_.isvalid
      L3_1 = A1_1.interactors
      L3_1 = L3_1[1]
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = _UPVALUE2_.GetObjectUniqueID
        L3_1 = A1_1.interactors
        L3_1 = L3_1[1]
        L2_1 = L2_1(L3_1)
        A0_1._obLootObjUniqueID = L2_1
    end
  end
  else
    A0_1._obLootObjUniqueID = nil
  end
end

-- Original source =?, lines 970-975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetSourceLootObj]
LootingServer.GetSourceLootObj = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L3_1 = A0_1
  L2_1 = A0_1.GetTargetLootObjs
  L4_1 = nil
  L5_1 = {}
  L6_1 = A1_1
  L5_1[1] = L6_1
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  if L2_1 then
    L3_1 = L2_1[1]
    if L3_1 then
      L3_1 = L2_1[1]
      return L3_1
    end
  end
end

-- Original source =?, lines 978-1023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetTargetLootObjs]
LootingServer.GetTargetLootObjs = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L3_1 = {}
  if not A1_1 then
    L4_1 = #A2_1
    if L4_1 == 1 then
      L5_1 = A0_1
      L4_1 = A0_1.GetItemDataByGid
      L6_1 = A2_1[1]
      L6_1 = L6_1.gid
      L4_1 = L4_1(L5_1, L6_1)
      if L4_1 then
        A1_1 = L4_1.InSlot
      end
    end
  end
  if A1_1 then
    L5_1 = A1_1
    L4_1 = A1_1.GetSlotGroup
    L4_1 = L4_1(L5_1)
    L6_1 = A0_1
    L5_1 = A0_1.GetSelfSlotGroup
    L5_1 = L5_1(L6_1)
    if L4_1 == L5_1 then
      L6_1 = A0_1
      L5_1 = A0_1.GetCharacterInventoryMgr
      L5_1 = L5_1(L6_1)
      L6_1 = isvalid
      L7_1 = L5_1
      L6_1 = L6_1(L7_1)
      if L6_1 then
        L6_1 = table
        L6_1 = L6_1.insert
        L7_1 = L3_1
        L8_1 = L5_1
        L6_1(L7_1, L8_1)
      end
    else
      L5_1 = ESlotGroup
      L5_1 = L5_1.Nearby
      if L4_1 == L5_1 then
        L5_1 = A1_1.SlotType
        L6_1 = ESlotType
        L6_1 = L6_1.NearbyPickups
        if L5_1 == L6_1 then
          L6_1 = #A2_1
          if 0 < L6_1 then
            L6_1 = ipairs
            L7_1 = A2_1
            L6_1, L7_1, L8_1 = L6_1(L7_1)
            for L9_1, L10_1 in L6_1, L7_1, L8_1 do
              L12_1 = A0_1
              L11_1 = A0_1.GetCurrentNearbyPickupByGID
              L13_1 = L10_1.gid
              L11_1 = L11_1(L12_1, L13_1)
              if L11_1 then
                L12_1 = table
                L12_1 = L12_1.insert
                L13_1 = L3_1
                L14_1 = L11_1
                L12_1(L13_1, L14_1)
              end
            end
          else
          end
        else
          L7_1 = A0_1
          L6_1 = A0_1.GetCurrentInteractingBox
          L6_1 = L6_1(L7_1)
          if L6_1 then
            L7_1 = table
            L7_1 = L7_1.insert
            L8_1 = L3_1
            L9_1 = L6_1
            L7_1(L8_1, L9_1)
          end
        end
      else
        L5_1 = ESlotGroup
        L5_1 = L5_1.DeadBody
        if L4_1 == L5_1 then
          L6_1 = A0_1
          L5_1 = A0_1.GetCurrentInteractingBox
          L5_1 = L5_1(L6_1)
          if L5_1 then
            L6_1 = table
            L6_1 = L6_1.insert
            L7_1 = L3_1
            L8_1 = L5_1
            L6_1(L7_1, L8_1)
          end
        end
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 1025-1055.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetSlotGroupByLootObj]
LootingServer.GetSlotGroupByLootObj = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = false
  L3_1 = L3_1(L4_1, L5_1)
  A2_1 = L3_1
  L3_1 = isvalid
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = ESlotGroup
    L3_1 = L3_1.None
    return L3_1
  end
  L3_1 = Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.IsInOBMode
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = Facade
    L3_1 = L3_1.GameFlowManager
    L4_1 = L3_1
    L3_1 = L3_1.GetOBInvMgr
    L3_1 = L3_1(L4_1)
    if A1_1 == L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1.GetSelfSlotGroup
      return L3_1(L4_1)
    end
  else
    L4_1 = A0_1
    L3_1 = A0_1.GetCharacterInventoryMgr
    L3_1 = L3_1(L4_1)
    if A1_1 == L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1.GetSelfSlotGroup
      return L3_1(L4_1)
    end
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetCurrentInteractingBox
  L3_1 = L3_1(L4_1)
  if L3_1 == A1_1 then
    L4_1 = A0_1
    L3_1 = A0_1.GetCurrentInteractorType
    L3_1 = L3_1(L4_1)
    L4_1 = EGamePickupType
    L4_1 = L4_1.SceneBox
    if L3_1 ~= L4_1 then
      L4_1 = EGamePickupType
      L4_1 = L4_1.DropContainer
      if L3_1 ~= L4_1 then
        goto lbl_55
      end
    end
    L4_1 = ESlotGroup
    L4_1 = L4_1.Nearby
    do return L4_1 end
    goto lbl_62
    ::lbl_55::
    L4_1 = EGamePickupType
    L4_1 = L4_1.NearbyDeadBody
    if L3_1 == L4_1 then
      L4_1 = ESlotGroup
      L4_1 = L4_1.DeadBody
      return L4_1
    end
  end
  ::lbl_62::
  if A2_1 then
    L3_1 = pairs
    L4_1 = A0_1._nearbyPickupMapping
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = isvalid
      L9_1 = L7_1
      L8_1 = L8_1(L9_1)
      if L8_1 and L7_1 == A1_1 then
        L8_1 = ESlotGroup
        L8_1 = L8_1.Nearby
        return L8_1
      end
    end
  end
  L3_1 = ESlotGroup
  L3_1 = L3_1.None
  return L3_1
end

-- Original source =?, lines 1058-1061.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:EquipPveWeapon]
LootingServer.EquipPveWeapon = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1.GetCharacterInventoryMgr
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.ServerEquipPveWeapon
  L5_1 = A1_1.gid
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1064-1186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:ProcessItemMoveCmd]
LootingServer.ProcessItemMoveCmd = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1
  L2_1 = A1_1.item
  L3_1 = A1_1.originLoc
  L4_1 = A1_1.targetLoc
  L5_1 = L2_1.InSlot
  L6_1 = L4_1.ItemSlot
  if L5_1 then
    L7_1 = L5_1.SlotType
    if L7_1 then
      goto lbl_12
    end
  end
  L7_1 = 0
  ::lbl_12::
  if L6_1 then
    L8_1 = L6_1.SlotType
    if L8_1 then
      goto lbl_18
    end
  end
  L8_1 = 0
  ::lbl_18::
  if L5_1 then
    L10_1 = L5_1
    L9_1 = L5_1.GetSlotGroup
    L9_1 = L9_1(L10_1)
    if L9_1 then
      goto lbl_25
    end
  end
  L9_1 = 0
  ::lbl_25::
  if L6_1 then
    L11_1 = L6_1
    L10_1 = L6_1.GetSlotGroup
    L10_1 = L10_1(L11_1)
    if L10_1 then
      goto lbl_32
    end
  end
  L10_1 = 0
  ::lbl_32::
  if L2_1 then
    L11_1 = L2_1.gid
    if L11_1 then
      L11_1 = TimeUtil
      L11_1 = L11_1.GetCurrentTimeMillis
      L11_1 = L11_1()
      L12_1 = A0_1.gid2LastMoveTime
      L13_1 = L2_1.gid
      L12_1 = L12_1[L13_1]
      if L12_1 then
        L13_1 = L11_1 - L12_1
        if L13_1 < 0.3 then
          L13_1 = _UPVALUE1_
          L14_1 = "LootingServer:ProcessItemMoveCmd too frequent move"
          L15_1 = L2_1.name
          L16_1 = L2_1.gid
          L17_1 = L12_1
          L18_1 = L11_1
          L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
          L13_1 = false
          return L13_1
        end
      end
      L13_1 = A0_1.gid2LastMoveTime
      L14_1 = L2_1.gid
      L13_1[L14_1] = L11_1
    end
  end
  L12_1 = A0_1
  L11_1 = A0_1.CheckItemPendingMove
  L13_1 = L2_1
  L11_1 = L11_1(L12_1, L13_1)
  if L11_1 then
    L11_1 = _UPVALUE2_
    L12_1 = "LootingServer:ProcessItemMoveCmd block because CheckItemPendingMove=true"
    L13_1 = L2_1.name
    L14_1 = L2_1.gid
    L11_1(L12_1, L13_1, L14_1)
    L11_1 = false
    return L11_1
  end
  L12_1 = A0_1
  L11_1 = A0_1.ProcessNearbyPickupLocalMoveCmd
  L13_1 = A1_1
  L11_1 = L11_1(L12_1, L13_1)
  if L11_1 then
    L11_1 = true
    return L11_1
  end
  L11_1 = _UPVALUE1_
  L12_1 = string
  L12_1 = L12_1.format
  L13_1 = "ProcessItemMoveCmd,ID=[%s],GID=[%s],from Group=[%s],Slot=[%s],X=[%s],Y=[%s],Index=[%s],bRotated=[%s] to Group=[%s],Slot=[%s],X=[%s],Y=[%s],Index=[%s],bRotated=[%s],bAllowContainerReplaceFailBackup=[%s],bDropItemsFromContainer=[%s],bForceReplaceShell=[%s]"
  L14_1 = L2_1.name
  L15_1 = L2_1.gid
  L16_1 = L9_1
  L17_1 = L7_1
  L18_1 = L3_1.X
  L19_1 = L3_1.Y
  L20_1 = L3_1.SubIndex
  L21_1 = L3_1.bRotated
  if L21_1 then
    L21_1 = "true"
    if L21_1 then
      goto lbl_97
    end
  end
  L21_1 = "false"
  ::lbl_97::
  L22_1 = L10_1
  L23_1 = L8_1
  L24_1 = L4_1.X
  L25_1 = L4_1.Y
  L26_1 = L4_1.SubIndex
  L27_1 = L4_1.bRotated
  if L27_1 then
    L27_1 = "true"
    if L27_1 then
      goto lbl_109
    end
  end
  L27_1 = "false"
  ::lbl_109::
  L29_1 = A1_1
  L28_1 = A1_1.GetAllowContainerReplaceFailBackup
  L28_1 = L28_1(L29_1)
  if L28_1 then
    L28_1 = "true"
    if L28_1 then
      goto lbl_117
    end
  end
  L28_1 = "false"
  ::lbl_117::
  L30_1 = A1_1
  L29_1 = A1_1.IsDropItemsFromContainer
  L29_1 = L29_1(L30_1)
  if L29_1 then
    L29_1 = "true"
    if L29_1 then
      goto lbl_125
    end
  end
  L29_1 = "false"
  ::lbl_125::
  L31_1 = A1_1
  L30_1 = A1_1.IsForceReplaceShell
  L30_1 = L30_1(L31_1)
  if L30_1 then
    L30_1 = "true"
    if L30_1 then
      goto lbl_133
    end
  end
  L30_1 = "false"
  ::lbl_133::
  L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1)
  L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1)
  L12_1 = A0_1
  L11_1 = A0_1.AddMoveCmdCache
  L13_1 = A1_1
  L11_1(L12_1, L13_1)
  L12_1 = A0_1
  L11_1 = A0_1.GetCharacterInventoryMgr
  L11_1 = L11_1(L12_1)
  L12_1 = _UPVALUE3_
  L12_1 = L12_1()
  L13_1 = L2_1.gid
  L12_1.SourceGid = L13_1
  L13_1 = L12_1.TargetGids
  L14_1 = ipairs
  L15_1 = A1_1.targetItems
  L14_1, L15_1, L16_1 = L14_1(L15_1)
  for L17_1, L18_1 in L14_1, L15_1, L16_1 do
    L20_1 = L13_1
    L19_1 = L13_1.Add
    L21_1 = L18_1.gid
    L19_1(L20_1, L21_1)
  end
  L12_1.TargetGids = L13_1
  L14_1 = A1_1.gid
  L12_1.CmdGid = L14_1
  L14_1 = A1_1.gid
  A0_1.lastSendCmdGid = L14_1
  L12_1.SourcePos = L7_1
  L12_1.TargetPos = L8_1
  L14_1 = L4_1.X
  L12_1.TargetX = L14_1
  L14_1 = L4_1.Y
  L12_1.TargetY = L14_1
  L14_1 = L4_1.bRotated
  L12_1.bRotated = L14_1
  L14_1 = A1_1.moveNum
  L12_1.moveNum = L14_1
  L14_1 = L4_1.SubIndex
  L12_1.TargetIndex = L14_1
  L15_1 = A1_1
  L14_1 = A1_1.GetAllowContainerReplaceFailBackup
  L14_1 = L14_1(L15_1)
  L12_1.bAllowContainerReplaceFailBackup = L14_1
  L15_1 = A1_1
  L14_1 = A1_1.IsDropItemsFromContainer
  L14_1 = L14_1(L15_1)
  L12_1.bDropItemsFromContainer = L14_1
  L15_1 = A1_1
  L14_1 = A1_1.IsForceReplaceShell
  L14_1 = L14_1(L15_1)
  L12_1.bForceReplaceShell = L14_1
  L15_1 = A1_1
  L14_1 = A1_1.IsAllowRelocate
  L14_1 = L14_1(L15_1)
  L12_1.bAllowRelocate = L14_1
  L15_1 = A0_1
  L14_1 = A0_1.GetSourceLootObj
  L16_1 = A1_1.item
  L14_1 = L14_1(L15_1, L16_1)
  A1_1.SourceLootObj = L14_1
  L15_1 = A0_1
  L14_1 = A0_1.GetTargetLootObjs
  L16_1 = L6_1
  L17_1 = A1_1.targetItems
  L14_1 = L14_1(L15_1, L16_1, L17_1)
  A1_1.TargetLootObjs = L14_1
  L14_1 = A1_1.SourceLootObj
  L12_1.SourceLootObj = L14_1
  L14_1 = A1_1.TargetLootObjs
  L12_1.TargetLootObjs = L14_1
  L14_1 = Facade
  L14_1 = L14_1.GameFlowManager
  L15_1 = L14_1
  L14_1 = L14_1.GetCharacter
  L14_1 = L14_1(L15_1)
  L15_1 = L14_1 or L15_1
  if L14_1 then
    L15_1 = L14_1.InteractorComponent
  end
  if L15_1 then
    L17_1 = L15_1
    L16_1 = L15_1.Get1PInteractOrginPosAndForwardForDSByLSI
    L18_1 = L12_1.SourceLootObj
    L19_1 = FVector
    L19_1 = L19_1.ZeroVector
    L20_1 = FVector
    L20_1 = L20_1.ZeroVector
    L21_1 = false
    L16_1, L17_1, L18_1 = L16_1(L17_1, L18_1, L19_1, L20_1, L21_1)
    L12_1.OriginPos1P = L16_1
    L12_1.OriginForward1P = L17_1
    L12_1.bHitInteractor1P = L18_1
  end
  L12_1.bUseErrorLog = false
  L17_1 = L11_1
  L16_1 = L11_1.ClientSendItemMoveCmd
  L18_1 = L12_1
  L19_1 = true
  L16_1(L17_1, L18_1, L19_1)
  L16_1 = UKismetSystemLibrary
  L16_1 = L16_1.IsStandalone
  L17_1 = GetWorld
  L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1 = L17_1()
  L16_1 = L16_1(L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1)
  if not L16_1 then
    L17_1 = A1_1
    L16_1 = A1_1.ProcessLocally
    L18_1 = true
    L16_1(L17_1, L18_1)
    L17_1 = A0_1
    L16_1 = A0_1.AddTimeoutTimer
    L18_1 = A1_1
    L16_1(L17_1, L18_1)
  end
  L16_1 = true
  return L16_1
end

-- Original source =?, lines 1189-1211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:AddTimeoutTimer]
LootingServer.AddTimeoutTimer = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1.ITEM_MOVE_TIMEOUT_SECONDS
  if 0 < L2_1 then
    L2_1 = A1_1.gid
    if L2_1 then
      L3_1 = Timer
      L3_1 = L3_1.DelayCall
      L4_1 = A0_1.ITEM_MOVE_TIMEOUT_SECONDS
      
      function L5_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = A0_1
        L1_2 = L0_2
        L0_2 = L0_2.GetMoveCmdCache
        L2_2 = _UPVALUE1_
        L0_2 = L0_2(L1_2, L2_2)
        if L0_2 then
          L1_2 = A0_1.ITEM_MOVE_TIMEOUT_REVERT
          if L1_2 then
            L1_2 = L0_2.bPrebehave
            if L1_2 then
              L2_2 = L0_2
              L1_2 = L0_2.RevertLocalProcess
              L3_2 = true
              L4_2 = true
              L1_2(L2_2, L3_2, L4_2)
            end
          end
          L1_2 = A0_1.ITEM_MOVE_TIMEOUT_REFRESH_UI
          if L1_2 then
            L1_2 = A0_1.Events
            L1_2 = L1_2.evtItemMoveTimeOutRefreshUI
            L2_2 = L1_2
            L1_2 = L1_2.Invoke
            L3_2 = L0_2
            L1_2(L2_2, L3_2)
          end
          L1_2 = A0_1.ITEM_MOVE_TIMEOUT_REMOVE_CACHE
          if L1_2 then
            L1_2 = A0_1
            L2_2 = L1_2
            L1_2 = L1_2.RemoveMoveCmdCache
            L3_2 = _UPVALUE1_
            L1_2(L2_2, L3_2)
          end
          L0_2.bIsTimeOut = true
        end
      end
      
      L6_1 = A0_1
      L3_1 = L3_1(L4_1, L5_1, L6_1)
      A1_1.timeoutTimer = L3_1
    end
  end
end

-- Original source =?, lines 1213-1219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:MarkAllCmdReverted]
LootingServer.MarkAllCmdReverted = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = pairs
  L2_1 = A0_1._cacheRecentMoveCmds
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = L5_1.bPrebehave
    if L6_1 then
      L6_1 = L5_1.bReverted
      if not L6_1 then
        L5_1.bReverted = true
      end
    end
  end
end

-- Original source =?, lines 1222-1311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:ReloadAllItems]
LootingServer.ReloadAllItems = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
  L1_1 = _ENV
  L2_1 = "LootingServer:ReloadAllItems"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.ipairs
  L2_1 = A0_1._propChangeList
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L7_1 = A0_1
    L6_1 = A0_1._FreePropChange
    L8_1 = L5_1
    L6_1(L7_1, L8_1)
  end
  L1_1 = {}
  A0_1._propChangeList = L1_1
  L1_1 = _UPVALUE1_.pairs
  L2_1 = A0_1._itemMoveFrameTaskIds
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_.Facade
    L6_1 = L6_1.LuaFramingManager
    L7_1 = L6_1
    L6_1 = L6_1.CancelFrameTask
    L8_1 = L5_1
    L6_1(L7_1, L8_1)
  end
  L1_1 = {}
  A0_1._itemMoveFrameTaskIds = L1_1
  L1_1 = {}
  A0_1._itemMoveEvents = L1_1
  L1_1 = {}
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.IsInOBMode
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.GetSelfSlotGroup
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.GameFlowManager
    L4_1 = L3_1
    L3_1 = L3_1.GetOBInvMgr
    L3_1 = L3_1(L4_1)
    L1_1[L2_1] = L3_1
  else
    L3_1 = A0_1
    L2_1 = A0_1.GetSelfSlotGroup
    L2_1 = L2_1(L3_1)
    L4_1 = A0_1
    L3_1 = A0_1.GetCharacterInventoryMgr
    L3_1 = L3_1(L4_1)
    L1_1[L2_1] = L3_1
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetCurrentInteractingBox
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L4_1 = A0_1
    L3_1 = A0_1.GetSlotGroupByLootObj
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = _UPVALUE1_.ESlotGroup
    L4_1 = L4_1.None
    if L3_1 ~= L4_1 then
      L1_1[L3_1] = L2_1
    end
  end
  L3_1 = {}
  L4_1 = {}
  L5_1 = _UPVALUE1_.pairs
  L6_1 = L1_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = {}
    L11_1 = _UPVALUE1_.ESlotGroup
    L11_1 = L11_1.Nearby
    if L8_1 == L11_1 then
      L12_1 = A0_1
      L11_1 = A0_1.GetCurrentInteractorType
      L11_1 = L11_1(L12_1)
      L12_1 = _UPVALUE1_.EGamePickupType
      L12_1 = L12_1.DropContainer
      if L11_1 == L12_1 then
        L12_1 = L9_1
        L11_1 = L9_1.GetPickupItemInfo
        L11_1 = L11_1(L12_1)
        if L11_1 then
          L12_1 = _UPVALUE1_.table
          L12_1 = L12_1.insert
          L13_1 = L10_1
          L14_1 = L11_1
          L12_1(L13_1, L14_1)
        end
      end
    end
    L12_1 = A0_1
    L11_1 = A0_1.GetSelfSlotGroup
    L11_1 = L11_1(L12_1)
    if L8_1 == L11_1 then
      L11_1 = _UPVALUE1_.Facade
      L11_1 = L11_1.GameFlowManager
      L12_1 = L11_1
      L11_1 = L11_1.IsInOBMode
      L11_1 = L11_1(L12_1)
      if L11_1 then
        L11_1 = L9_1.InventoryItemArray
        L10_1 = L11_1.Items
      else
        L12_1 = L9_1
        L11_1 = L9_1.GetAllInventory
        L13_1 = L10_1
        L14_1 = false
        L11_1 = L11_1(L12_1, L13_1, L14_1)
        L10_1 = L11_1
      end
    else
      L12_1 = L9_1
      L11_1 = L9_1.GetSubPickups
      L13_1 = L10_1
      L11_1 = L11_1(L12_1, L13_1)
      L10_1 = L11_1
    end
    L11_1 = _UPVALUE1_.pairs
    L12_1 = L10_1
    L11_1, L12_1, L13_1 = L11_1(L12_1)
    for L14_1, L15_1 in L11_1, L12_1, L13_1 do
      L16_1 = L15_1.ItemGid
      L16_1 = L3_1[L16_1]
      if L16_1 then
        L16_1 = L15_1.ModifyTimeStamp
        L17_1 = L15_1.ItemGid
        L17_1 = L3_1[L17_1]
        L17_1 = L17_1.ModifyTimeStamp
        if not (L16_1 > L17_1) then
          L17_1 = L15_1
          L16_1 = L15_1.GetDescCount
          L16_1 = L16_1(L17_1)
          L17_1 = L15_1.ItemGid
          L17_1 = L3_1[L17_1]
          L18_1 = L17_1
          L17_1 = L17_1.GetDescCount
          L17_1 = L17_1(L18_1)
          if not (L16_1 > L17_1) then
            L17_1 = L15_1
            L16_1 = L15_1.GetAttrDescCount
            L16_1 = L16_1(L17_1)
            L17_1 = L15_1.ItemGid
            L17_1 = L3_1[L17_1]
            L18_1 = L17_1
            L17_1 = L17_1.GetAttrDescCount
            L17_1 = L17_1(L18_1)
          end
        end
        if L16_1 > L17_1 then
          L16_1 = L15_1.ItemGid
          L3_1[L16_1] = L15_1
          L16_1 = L15_1.ItemGid
          L4_1[L16_1] = L8_1
        end
      else
        L16_1 = L15_1.ItemGid
        L3_1[L16_1] = L15_1
        L16_1 = L15_1.ItemGid
        L4_1[L16_1] = L8_1
      end
    end
  end
  L5_1 = _UPVALUE1_.pairs
  L6_1 = L1_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = {}
    L11_1 = _UPVALUE1_.pairs
    L12_1 = L4_1
    L11_1, L12_1, L13_1 = L11_1(L12_1)
    for L14_1, L15_1 in L11_1, L12_1, L13_1 do
      if L15_1 == L8_1 then
        L16_1 = L3_1[L14_1]
        L10_1[L14_1] = L16_1
      end
    end
    L11_1 = {}
    L13_1 = A0_1
    L12_1 = A0_1.GetSlotTypesByGroup
    L14_1 = L8_1
    L16_1 = A0_1
    L15_1 = A0_1.GetCurrentInteractorType
    L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1 = L15_1(L16_1)
    L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1)
    L13_1 = _UPVALUE1_.pairs
    L14_1 = L12_1
    L13_1, L14_1, L15_1 = L13_1(L14_1)
    for L16_1, L17_1 in L13_1, L14_1, L15_1 do
      L18_1 = _UPVALUE1_.Server
      L18_1 = L18_1.InventoryServer
      L19_1 = L18_1
      L18_1 = L18_1.GetSlot
      L20_1 = L17_1
      L21_1 = L8_1
      L18_1 = L18_1(L19_1, L20_1, L21_1)
      if L18_1 then
        L19_1 = _UPVALUE1_.pairs
        L21_1 = L18_1
        L20_1 = L18_1.GetItems_RefConst
        L20_1, L21_1, L22_1, L23_1, L24_1 = L20_1(L21_1)
        L19_1, L20_1, L21_1 = L19_1(L20_1, L21_1, L22_1, L23_1, L24_1)
        for L22_1, L23_1 in L19_1, L20_1, L21_1 do
          L24_1 = L23_1.gid
          L11_1[L24_1] = L23_1
        end
      end
    end
    L14_1 = A0_1
    L13_1 = A0_1._diff
    L15_1 = L11_1
    L16_1 = L10_1
    L17_1 = L8_1
    L18_1 = true
    L13_1 = L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
    L15_1 = A0_1
    L14_1 = A0_1._ProcessPropChangeList
    L16_1 = L13_1
    L14_1(L15_1, L16_1)
    L14_1 = _UPVALUE1_.ipairs
    L15_1 = L13_1
    L14_1, L15_1, L16_1 = L14_1(L15_1)
    for L17_1, L18_1 in L14_1, L15_1, L16_1 do
      L20_1 = A0_1
      L19_1 = A0_1._FreePropChange
      L21_1 = L18_1
      L19_1(L20_1, L21_1)
    end
  end
end

-- Original source =?, lines 1314-1361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:ProcessNearbyPickupLocalMoveCmd]
LootingServer.ProcessNearbyPickupLocalMoveCmd = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = A1_1.item
  L3_1 = A1_1.originLoc
  L3_1 = L3_1.ItemSlot
  L3_1 = L3_1.SlotType
  L4_1 = ESlotType
  L4_1 = L4_1.NearbyPickups
  L3_1 = L3_1 == L4_1
  L4_1 = A1_1.targetLoc
  L4_1 = L4_1.ItemSlot
  L4_1 = L4_1.SlotType
  L5_1 = ESlotType
  L5_1 = L5_1.NearbyPickups
  L4_1 = L4_1 == L5_1
  L5_1 = Server
  L5_1 = L5_1.InventoryServer
  L6_1 = L5_1
  L5_1 = L5_1.GetSlot
  L7_1 = ESlotType
  L7_1 = L7_1.NearbyPickups
  L8_1 = ESlotGroup
  L8_1 = L8_1.Nearby
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L6_1 = A1_1.targetLoc
  L7_1 = L6_1
  L6_1 = L6_1.IsAnywhere
  L6_1 = L6_1(L7_1)
  L7_1 = A1_1.moveNum
  L8_1 = L2_1.num
  L7_1 = L7_1 ~= L8_1
  if L7_1 then
    L8_1 = false
    return L8_1
  end
  if L3_1 and L4_1 and L6_1 then
    L8_1 = true
    return L8_1
  end
  if L3_1 then
    L9_1 = L5_1
    L8_1 = L5_1.SetCachedLoc
    L10_1 = L2_1.gid
    L11_1 = nil
    L8_1(L9_1, L10_1, L11_1)
  end
  if L4_1 and not L6_1 then
    L9_1 = L5_1
    L8_1 = L5_1.SetCachedLoc
    L10_1 = L2_1.gid
    L11_1 = A1_1.targetLoc
    L8_1(L9_1, L10_1, L11_1)
  end
  if L3_1 and L4_1 then
    L8_1 = A1_1.targetItems
    L8_1 = #L8_1
    if 0 < L8_1 then
      L8_1 = true
      return L8_1
    else
      L9_1 = L5_1
      L8_1 = L5_1.SetItemPosFromLoc
      L10_1 = L2_1
      L11_1 = A1_1.targetLoc
      L8_1(L9_1, L10_1, L11_1)
      L8_1 = {}
      L8_1.item = L2_1
      L9_1 = A1_1.originLoc
      L8_1.OldLoc = L9_1
      L9_1 = A1_1.targetLoc
      L8_1.NewLoc = L9_1
      L8_1.bInternalMove = true
      L9_1 = PropChangeType
      L9_1 = L9_1.Move
      L8_1.Reason = L9_1
      L10_1 = A0_1
      L9_1 = A0_1.AddPendingItemMoveEvent
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
      L9_1 = true
      return L9_1
    end
  end
  L8_1 = false
  return L8_1
end

-- Original source =?, lines 1364-1381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetItemInfoModifyState]
LootingServer.GetItemInfoModifyState = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  if A1_1 and A2_1 then
    L3_1 = A1_1.ModifyTimeStamp
    L4_1 = A2_1.modifyTimeStamp
    L3_1 = L3_1 < L4_1
    if L3_1 then
      L4_1 = OutOfDate
      return L4_1
    end
    L4_1 = A1_1.ModifyTimeStamp
    L5_1 = A2_1.modifyTimeStamp
    L4_1 = L4_1 == L5_1
    if L4_1 then
      L5_1 = NotModified
      return L5_1
    end
    L5_1 = Advanced
    return L5_1
  end
  L3_1 = NotModified
  return L3_1
end

-- Original source =?, lines 1384-1413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:CreateItemData]
LootingServer.CreateItemData = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L3_1 = A1_1.ItemGid
  L4_1 = nil
  L5_1 = A0_1._slotItemMap
  L5_1 = L5_1[L3_1]
  if not L5_1 then
    L5_1 = ToUint64
    L6_1 = A1_1.ItemId
    L5_1 = L5_1(L6_1)
    L6_1 = A1_1.ItemCount
    L7_1 = _UPVALUE1_.ItemBase
    L8_1 = L7_1
    L7_1 = L7_1.New
    L9_1 = L5_1
    L10_1 = L6_1
    L11_1 = L3_1
    L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
    L4_1 = L7_1
    L7_1 = A0_1._slotItemMap
    L7_1[L3_1] = L4_1
  else
    L5_1 = A0_1._slotItemMap
    L4_1 = L5_1[L3_1]
    L5_1 = L4_1.InSlot
    if L5_1 then
      L5_1 = L4_1.InSlot
      if L5_1 ~= A2_1 then
        L6_1 = A0_1
        L5_1 = A0_1.GetItemInfoModifyState
        L7_1 = A1_1
        L8_1 = L4_1
        L5_1 = L5_1(L6_1, L7_1, L8_1)
        L6_1 = _UPVALUE2_.OutOfDate
        L5_1 = L5_1 == L6_1
        if L5_1 then
          L6_1 = _UPVALUE3_
          L7_1 = _UPVALUE1_.string
          L7_1 = L7_1.format
          L8_1 = "LootingServer:CreateItemData forbidden because item=(gid=%d name=%s) has more advanced version in slot=(group=%d type=%d) than slot=(group=%d type=%d)"
          L9_1 = L4_1.gid
          L10_1 = L4_1.name
          L11_1 = L4_1.InSlot
          L12_1 = L11_1
          L11_1 = L11_1.GetSlotGroup
          L11_1 = L11_1(L12_1)
          L12_1 = L4_1.InSlot
          L12_1 = L12_1.SlotType
          L14_1 = A2_1
          L13_1 = A2_1.GetSlotGroup
          L13_1 = L13_1(L14_1)
          L14_1 = A2_1.SlotType
          L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
          L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
          return
        end
      end
    end
  end
  L6_1 = L4_1
  L5_1 = L4_1.SetRawCppInfo
  L7_1 = A1_1
  L5_1(L6_1, L7_1)
  L6_1 = L4_1
  L5_1 = L4_1.AddToSlot
  L7_1 = A2_1
  L8_1 = false
  L5_1(L6_1, L7_1, L8_1)
  L6_1 = A2_1
  L5_1 = A2_1.SetItemPosFromCppItemLocation
  L7_1 = L4_1
  L8_1 = A1_1.ItemSpaceLocation
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L6_1 = _UPVALUE1_.Server
  L6_1 = L6_1.InventoryServer
  L7_1 = L6_1
  L6_1 = L6_1.AddItemToList
  L8_1 = L4_1
  L9_1 = A2_1
  L6_1(L7_1, L8_1, L9_1)
  L6_1 = L4_1
  L7_1 = L5_1
  return L6_1, L7_1
end

-- Original source =?, lines 1415-1427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:CheckWeaponCanUnequipAmmo]
LootingServer.CheckWeaponCanUnequipAmmo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = A0_1
  L2_1 = A0_1.GetItemDataByGid
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L3_1 = false
    return L3_1
  end
  L4_1 = L2_1
  L3_1 = L2_1.GetRawDescObj
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L4_1 = false
    return L4_1
  end
  L5_1 = A0_1
  L4_1 = A0_1.CheckCanUnequipAmmo
  L7_1 = L3_1
  L6_1 = L3_1.GetAmmoDataItems
  L6_1, L7_1 = L6_1(L7_1)
  return L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 1727-1742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_OnClientInventoryManagerInit]
LootingServer.OnClientInventoryManagerInit = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = isvalid
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = A1_1.CheckCanUnequipAmmoDelegate
    L3_1 = L2_1
    L2_1 = L2_1.Bind
    L4_1 = A0_1.CheckCanUnequipAmmo
    L5_1 = A0_1
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = A1_1.CheckToUnequipAmmoHasEnoughSpaceDelegate
    L3_1 = L2_1
    L2_1 = L2_1.Bind
    L4_1 = A0_1.CheckToUnequipAmmoHasEnoughSpace
    L5_1 = A0_1
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = A1_1.OwnerCharacter
    if L2_1 then
      L4_1 = L2_1
      L3_1 = L2_1.GetComponentByClass
      L5_1 = _UPVALUE1_
      L3_1 = L3_1(L4_1, L5_1)
      L4_1 = isvalid
      L5_1 = L3_1
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L4_1 = L3_1.OnOverloadValueChange
        L5_1 = L4_1
        L4_1 = L4_1.Add
        L6_1 = CreateCPlusCallBack
        L7_1 = A0_1._OnRoleLoadChanged
        L8_1 = A0_1
        L6_1, L7_1, L8_1 = L6_1(L7_1, L8_1)
        L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
        A0_1._onOverloadValueChangeDeleagteHandle = L4_1
        L4_1 = L3_1.OnSuperOverloadValueChange
        L5_1 = L4_1
        L4_1 = L4_1.Add
        L6_1 = CreateCPlusCallBack
        L7_1 = A0_1._OnRoleLoadChanged
        L8_1 = A0_1
        L6_1, L7_1, L8_1 = L6_1(L7_1, L8_1)
        L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
        A0_1._onSuperOverloadValueChangeHandle = L4_1
      end
    end
  end
end

-- Original source =?, lines 1744-1752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_diff].<upvalue:(*no name)>
LootingServer.diff = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = A1_1[L6_1]
    if not L8_1 then
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = L2_1
      L10_1 = L6_1
      L8_1(L9_1, L10_1)
    end
  end
  return L2_1
end

-- Original source =?, lines 1754-1762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_diff].<upvalue:(*no name)>
LootingServer.diff__L1754_1762 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = A1_1[L6_1]
    if L8_1 then
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = L2_1
      L10_1 = L6_1
      L8_1(L9_1, L10_1)
    end
  end
  return L2_1
end

-- Original source =?, lines 1767-1835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetChangeType]
LootingServer.GetChangeType = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L5_1 = setdefault
  L6_1 = A4_1
  L7_1 = false
  L5_1 = L5_1(L6_1, L7_1)
  A4_1 = L5_1
  if A1_1 ~= nil then
    L5_1 = A1_1.InSlot
    if L5_1 ~= nil then
      goto lbl_14
    end
  end
  L5_1 = PropChangeType
  L5_1 = L5_1.Add
  do return L5_1 end
  ::lbl_14::
  L5_1 = _UPVALUE1_.ToUint64
  L6_1 = A2_1.ItemId
  L5_1 = L5_1(L6_1)

  function L6_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L0_2 = _UPVALUE0_.id
    L1_2 = _UPVALUE1_
    if L0_2 ~= L1_2 then
      L0_2 = true
      return L0_2
    end
    L0_2 = _UPVALUE0_
    L1_2 = L0_2
    L0_2 = L0_2.GetSearchState
    L0_2 = L0_2(L1_2)
    L1_2 = ItemBase
    L1_2 = L1_2.GetSearchStateByItemInfo
    L2_2 = _UPVALUE3_
    L1_2 = L1_2(L2_2)
    if L0_2 ~= L1_2 then
      L2_2 = true
      return L2_2
    end
    L2_2 = _UPVALUE0_
    L3_2 = L2_2
    L2_2 = L2_2.GetTeamSearchingIndex
    L2_2 = L2_2(L3_2)
    L3_2 = ItemBase
    L3_2 = L3_2.GetTeamSearchingIndexByItemInfo
    L4_2 = _UPVALUE3_
    L3_2 = L3_2(L4_2)
    if L2_2 ~= L3_2 then
      L4_2 = true
      return L4_2
    end
    L4_2 = _UPVALUE0_.bindType
    L5_2 = ItemBase
    L5_2 = L5_2.GetBindTypeByItemInfo
    L6_2 = _UPVALUE3_
    L5_2 = L5_2(L6_2)
    if L4_2 ~= L5_2 then
      L4_2 = true
      return L4_2
    end
    L4_2 = false
    return L4_2
  end

  if A4_1 then
    L7_1 = A1_1.InSlot
    L8_1 = L7_1
    L7_1 = L7_1.GetItemLocation
    L9_1 = A1_1
    L7_1 = L7_1(L8_1, L9_1)
    L8_1 = A2_1.AttachPosition
    L9_1 = A1_1.InSlot
    L9_1 = L9_1.SlotType
    L8_1 = L8_1 ~= L9_1
    if L8_1 then
      L9_1 = PropChangeType
      L9_1 = L9_1.Move
      return L9_1
    end
    L10_1 = A0_1
    L9_1 = A0_1.GetItemInfoModifyState
    L11_1 = A2_1
    L12_1 = A1_1
    L9_1 = L9_1(L10_1, L11_1, L12_1)
    L10_1 = _UPVALUE2_.NotModified
    L9_1 = L9_1 == L10_1
    if L9_1 then
      L10_1 = L6_1
      L10_1 = L10_1()
      if L10_1 then
        A1_1.bNeedRefresh = true
        L10_1 = PropChangeType
        L10_1 = L10_1.Modify
        return L10_1
      end
      L10_1 = PropChangeType
      L10_1 = L10_1.PropChangeNone
      return L10_1
    end
  else
    L8_1 = A0_1
    L7_1 = A0_1.GetItemInfoModifyState
    L9_1 = A2_1
    L10_1 = A1_1
    L7_1 = L7_1(L8_1, L9_1, L10_1)
    L8_1 = _UPVALUE2_.NotModified
    L7_1 = L7_1 == L8_1
    if L7_1 then
      L8_1 = L6_1
      L8_1 = L8_1()
      if L8_1 then
        A1_1.bNeedRefresh = true
        L8_1 = PropChangeType
        L8_1 = L8_1.Modify
        return L8_1
      end
      L8_1 = PropChangeType
      L8_1 = L8_1.PropChangeNone
      return L8_1
    end
    L8_1 = A1_1.InSlot
    L9_1 = L8_1
    L8_1 = L8_1.GetItemLocation
    L10_1 = A1_1
    L8_1 = L8_1(L9_1, L10_1)
    L9_1 = A2_1.AttachPosition
    L10_1 = A1_1.InSlot
    L10_1 = L10_1.SlotType
    L9_1 = L9_1 ~= L10_1
    if L9_1 then
      L10_1 = PropChangeType
      L10_1 = L10_1.Move
      return L10_1
    end
  end
  L7_1 = PropChangeType
  L7_1 = L7_1.Modify
  return L7_1
end

-- Original source =?, lines 1837-1876.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_diff]
LootingServer.diff__L1837_1876 = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L5_1 = setdefault
  L6_1 = A4_1
  L7_1 = false
  L5_1 = L5_1(L6_1, L7_1)
  A4_1 = L5_1
  L5_1 = _UPVALUE1_
  L6_1 = A2_1
  L7_1 = A1_1
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = _UPVALUE1_
  L7_1 = A1_1
  L8_1 = A2_1
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = _UPVALUE2_
  L8_1 = A2_1
  L9_1 = A1_1
  L7_1 = L7_1(L8_1, L9_1)
  L8_1 = {}
  L9_1 = ipairs
  L10_1 = L5_1
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L15_1 = A0_1
    L14_1 = A0_1.GetItemDataByGid
    L16_1 = L13_1
    L14_1 = L14_1(L15_1, L16_1)
    L15_1 = A2_1[L13_1]
    L17_1 = A0_1
    L16_1 = A0_1._ObtainPropChange
    L18_1 = PropChangeType
    L18_1 = L18_1.Add
    L19_1 = L14_1
    L20_1 = L15_1
    L21_1 = A3_1
    L16_1 = L16_1(L17_1, L18_1, L19_1, L20_1, L21_1)
    L17_1 = table
    L17_1 = L17_1.insert
    L18_1 = L8_1
    L19_1 = L16_1
    L17_1(L18_1, L19_1)
  end
  L9_1 = ipairs
  L10_1 = L6_1
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = A1_1[L13_1]
    L16_1 = A0_1
    L15_1 = A0_1._ObtainPropChange
    L17_1 = PropChangeType
    L17_1 = L17_1.Del
    L18_1 = L14_1
    L19_1 = nil
    L20_1 = A3_1
    L15_1 = L15_1(L16_1, L17_1, L18_1, L19_1, L20_1)
    L16_1 = table
    L16_1 = L16_1.insert
    L17_1 = L8_1
    L18_1 = L15_1
    L16_1(L17_1, L18_1)
  end
  L9_1 = ipairs
  L10_1 = L7_1
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = A1_1[L13_1]
    L15_1 = A2_1[L13_1]
    L17_1 = A0_1
    L16_1 = A0_1.GetChangeType
    L18_1 = L14_1
    L19_1 = L15_1
    L20_1 = A3_1
    L21_1 = A4_1
    L16_1 = L16_1(L17_1, L18_1, L19_1, L20_1, L21_1)
    L17_1 = PropChangeType
    L17_1 = L17_1.PropChangeNone
    if L16_1 ~= L17_1 then
      L18_1 = A0_1
      L17_1 = A0_1._ObtainPropChange
      L19_1 = L16_1
      L20_1 = L14_1
      L21_1 = L15_1
      L22_1 = A3_1
      L17_1 = L17_1(L18_1, L19_1, L20_1, L21_1, L22_1)
      L18_1 = table
      L18_1 = L18_1.insert
      L19_1 = L8_1
      L20_1 = L17_1
      L18_1(L19_1, L20_1)
    end
  end
  return L8_1
end

-- Original source =?, lines 1878-1898.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_ProcessPropChange_Delete]
LootingServer.ProcessPropChange_Delete = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = A1_1.OldItemData
  if L3_1 then
    L4_1 = L3_1.InSlot
    if L4_1 then
      goto lbl_9
    end
  end
  L4_1 = false
  do return L4_1 end
  ::lbl_9::
  L4_1 = L3_1.InSlot
  L6_1 = L4_1
  L5_1 = L4_1.GetItemLocation
  L7_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1)
  L7_1 = L4_1
  L6_1 = L4_1.RemoveItem
  L8_1 = L3_1
  L6_1(L7_1, L8_1)
  L6_1 = {}
  L6_1.item = L3_1
  L6_1.OldLoc = L5_1
  L6_1.NewLoc = nil
  L6_1.bInternal = false
  L7_1 = PropChangeType
  L7_1 = L7_1.Del
  L6_1.Reason = L7_1
  L7_1 = table
  L7_1 = L7_1.insert
  L8_1 = A2_1
  L9_1 = L6_1
  L7_1(L8_1, L9_1)
end

-- Original source =?, lines 1900-1924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_ProcessPropChange_Add]
LootingServer.ProcessPropChange_Add = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L4_1 = A1_1.NewItemInfo
  L5_1 = A3_1 or L5_1
  if not A3_1 then
    L5_1 = L4_1.AttachPosition
  end
  L6_1 = A1_1.group
  L7_1 = Server
  L7_1 = L7_1.InventoryServer
  L8_1 = L7_1
  L7_1 = L7_1.GetSlot
  L9_1 = L5_1
  L10_1 = L6_1
  L7_1 = L7_1(L8_1, L9_1, L10_1)
  L8_1 = Server
  L8_1 = L8_1.InventoryServer
  L9_1 = L8_1
  L8_1 = L8_1.GetItemByGid
  L10_1 = L4_1.ItemGid
  L12_1 = A0_1
  L11_1 = A0_1.GetSelfSlotGroup
  L11_1, L12_1, L13_1, L14_1 = L11_1(L12_1)
  L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  L8_1 = L8_1 == nil
  L10_1 = A0_1
  L9_1 = A0_1.CreateItemData
  L11_1 = L4_1
  L12_1 = L7_1
  L9_1, L10_1 = L9_1(L10_1, L11_1, L12_1)
  if L9_1 and L8_1 then
    L12_1 = L9_1
    L11_1 = L9_1.SetLocalPickupFrame
    L13_1 = LuaTickController
    L14_1 = L13_1
    L13_1 = L13_1.Get
    L13_1 = L13_1(L14_1)
    L14_1 = L13_1
    L13_1 = L13_1.GetFrameIndex
    L13_1, L14_1 = L13_1(L14_1)
    L11_1(L12_1, L13_1, L14_1)
  end
  if L9_1 then
    L11_1 = {}
    L11_1.item = L9_1
    L11_1.OldLoc = nil
    L11_1.NewLoc = L10_1
    L11_1.bInternal = false
    L12_1 = PropChangeType
    L12_1 = L12_1.Add
    L11_1.Reason = L12_1
    L12_1 = table
    L12_1 = L12_1.insert
    L13_1 = A2_1
    L14_1 = L11_1
    L12_1(L13_1, L14_1)
  end
end

-- Original source =?, lines 1926-1945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_ProcessPropChange_Modify]
LootingServer.ProcessPropChange_Modify = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = A1_1.OldItemData
  L4_1 = A1_1.NewItemInfo
  L6_1 = L3_1
  L5_1 = L3_1.SetRawCppInfo
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
  L5_1 = L3_1.InSlot
  if not L5_1 then
    return
  end
  L5_1 = L3_1.InSlot
  L6_1 = L5_1
  L5_1 = L5_1.GetItemLocation
  L7_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = {}
  L6_1.item = L3_1
  L6_1.OldLoc = nil
  L6_1.NewLoc = L5_1
  L6_1.bInternal = false
  L7_1 = A1_1.bIncreaseOrDecrease
  L6_1.bIncreaseOrDecrease = L7_1
  L7_1 = PropChangeType
  L7_1 = L7_1.Modify
  L6_1.Reason = L7_1
  L7_1 = table
  L7_1 = L7_1.insert
  L8_1 = A2_1
  L9_1 = L6_1
  L7_1(L8_1, L9_1)
end

-- Original source =?, lines 1948-2047.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_IncrementalUpdateItems]
LootingServer.IncrementalUpdateItems = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1
  L5_1 = {}
  L6_1 = {}
  L7_1 = {}
  L8_1 = {}
  L10_1 = A0_1
  L9_1 = A0_1.GetSelfSlotGroup
  L9_1 = L9_1(L10_1)
  L10_1 = ESlotGroup
  L10_1 = L10_1.DeadBody
  L11_1 = ESlotGroup
  L11_1 = L11_1.Nearby
  L8_1[1] = L9_1
  L8_1[2] = L10_1
  L8_1[3] = L11_1
  L9_1 = {}
  L10_1 = ESlotType
  L10_1 = L10_1.BagSpaceContainer
  L11_1 = ESlotType
  L11_1 = L11_1.SafeBoxContainer
  L12_1 = ESlotType
  L12_1 = L12_1.KeyChainContainer
  L9_1[1] = L10_1
  L9_1[2] = L11_1
  L9_1[3] = L12_1
  L10_1 = ipairs
  L11_1 = L8_1
  L10_1, L11_1, L12_1 = L10_1(L11_1)
  for L13_1, L14_1 in L10_1, L11_1, L12_1 do
    L15_1 = ipairs
    L16_1 = L9_1
    L15_1, L16_1, L17_1 = L15_1(L16_1)
    for L18_1, L19_1 in L15_1, L16_1, L17_1 do
      L20_1 = Server
      L20_1 = L20_1.InventoryServer
      L21_1 = L20_1
      L20_1 = L20_1.GetSlot
      L22_1 = L19_1
      L23_1 = L14_1
      L20_1 = L20_1(L21_1, L22_1, L23_1)
      L5_1[L20_1] = 0
      L21_1 = L20_1.Length
      L6_1[L20_1] = L21_1
      L21_1 = L20_1.Width
      L7_1[L20_1] = L21_1
      L21_1 = ipairs
      L23_1 = L20_1
      L22_1 = L20_1.GetItems_RefConst
      L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1 = L22_1(L23_1)
      L21_1, L22_1, L23_1 = L21_1(L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1)
      for L24_1, L25_1 in L21_1, L22_1, L23_1 do
        L26_1 = L5_1[L20_1]
        L27_1 = L25_1.num
        L26_1 = L26_1 + L27_1
        L5_1[L20_1] = L26_1
      end
    end
  end
  L11_1 = A0_1
  L10_1 = A0_1._diff
  L12_1 = A1_1
  L13_1 = A2_1
  L14_1 = A3_1
  L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
  L12_1 = A0_1
  L11_1 = A0_1._InitTargetSpace
  L13_1 = A4_1
  L14_1 = A3_1
  L11_1(L12_1, L13_1, L14_1)
  L11_1 = _UPVALUE1_
  L12_1 = "LootingServer:IncrementalUpdateItems"
  L13_1 = table
  L13_1 = L13_1.nums
  L14_1 = A1_1
  L13_1 = L13_1(L14_1)
  L14_1 = table
  L14_1 = L14_1.nums
  L15_1 = A2_1
  L14_1 = L14_1(L15_1)
  L15_1 = A3_1
  L16_1 = #A4_1
  L17_1 = #L10_1
  L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L12_1 = A0_1
  L11_1 = A0_1.IsUsingFastArrayReplication
  L11_1 = L11_1(L12_1)
  if L11_1 then
    L11_1 = #L10_1
    if 0 < L11_1 then
      L11_1 = table
      L11_1 = L11_1.append
      L12_1 = A0_1._propChangeList
      L13_1 = L10_1
      L11_1(L12_1, L13_1)
      L11_1 = LuaTickController
      L12_1 = L11_1
      L11_1 = L11_1.Get
      L11_1 = L11_1(L12_1)
      L12_1 = L11_1
      L11_1 = L11_1.RegisterTick
      L13_1 = A0_1
      L11_1(L12_1, L13_1)
    end
  else
    L12_1 = A0_1
    L11_1 = A0_1._ProcessPropChangeList
    L13_1 = L10_1
    L11_1(L12_1, L13_1)
    L11_1 = ipairs
    L12_1 = L10_1
    L11_1, L12_1, L13_1 = L11_1(L12_1)
    for L14_1, L15_1 in L11_1, L12_1, L13_1 do
      L17_1 = A0_1
      L16_1 = A0_1._FreePropChange
      L18_1 = L15_1
      L16_1(L17_1, L18_1)
    end
  end
  L11_1 = ipairs
  L12_1 = L8_1
  L11_1, L12_1, L13_1 = L11_1(L12_1)
  for L14_1, L15_1 in L11_1, L12_1, L13_1 do
    L16_1 = ipairs
    L17_1 = L9_1
    L16_1, L17_1, L18_1 = L16_1(L17_1)
    for L19_1, L20_1 in L16_1, L17_1, L18_1 do
      L21_1 = 0
      L22_1 = Server
      L22_1 = L22_1.InventoryServer
      L23_1 = L22_1
      L22_1 = L22_1.GetSlot
      L24_1 = L20_1
      L25_1 = L15_1
      L22_1 = L22_1(L23_1, L24_1, L25_1)
      L23_1 = L22_1.Length
      L24_1 = L22_1.Width
      L25_1 = ipairs
      L27_1 = L22_1
      L26_1 = L22_1.GetItems_RefConst
      L26_1, L27_1, L28_1, L29_1, L30_1 = L26_1(L27_1)
      L25_1, L26_1, L27_1 = L25_1(L26_1, L27_1, L28_1, L29_1, L30_1)
      for L28_1, L29_1 in L25_1, L26_1, L27_1 do
        L30_1 = L29_1.num
        L21_1 = L21_1 + L30_1
      end
      L25_1 = L5_1[L22_1]
      if L21_1 == L25_1 then
        L25_1 = L6_1[L22_1]
        if L23_1 == L25_1 then
          L25_1 = L7_1[L22_1]
          if L24_1 == L25_1 then
            goto lbl_155
          end
        end
      end
      L25_1 = Server
      L25_1 = L25_1.InventoryServer
      L25_1 = L25_1.Events
      L25_1 = L25_1.evtUpdateItemCapacity
      L26_1 = L25_1
      L25_1 = L25_1.Invoke
      L27_1 = L22_1
      L28_1 = L5_1[L22_1]
      L28_1 = L21_1 > L28_1
      L25_1(L26_1, L27_1, L28_1)
      ::lbl_155::
    end
  end
  L11_1 = Server
  L11_1 = L11_1.InventoryServer
  L12_1 = L11_1
  L11_1 = L11_1.CalculateLootingAllCarryItemsWeight
  L11_1(L12_1)
end

-- Original source =?, lines 2056-2110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_PreProcessPropChangeList]
LootingServer.PreProcessPropChangeList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = _ENV
  L2_1 = _UPVALUE1_
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE2_.ipairs
    L2_1 = A0_1._propChangeList
    L1_1, L2_1, L3_1 = L1_1(L2_1)
    for L4_1, L5_1 in L1_1, L2_1, L3_1 do
      L7_1 = A0_1
      L6_1 = A0_1._PrintPropChange
      L8_1 = L5_1
      L9_1 = "LootingServer:_PreProcessPropChangeList [before]"
      L6_1(L7_1, L8_1, L9_1)
    end
  end
  L1_1 = {}
  L2_1 = _UPVALUE2_.ipairs
  L3_1 = A0_1._propChangeList
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.group
    L7_1 = L1_1[L7_1]
    if not L7_1 then
      L7_1 = L6_1.group
      L8_1 = {}
      L1_1[L7_1] = L8_1
    end
    L7_1 = L6_1.NewItemInfo
    if L7_1 then
      L7_1 = L6_1.NewItemInfo
      L7_1 = L7_1.ItemGid
      if L7_1 then
        goto lbl_40
      end
    end
    L7_1 = L6_1.OldItemData
    if L7_1 then
      L7_1 = L6_1.OldItemData
      L7_1 = L7_1.gid
    end
    ::lbl_40::
    if L7_1 then
      L8_1 = L6_1.group
      L8_1 = L1_1[L8_1]
      L8_1[L7_1] = L6_1
    end
  end
  L2_1 = {}
  L3_1 = _UPVALUE2_.pairs
  L4_1 = L1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE2_.pairs
    L9_1 = L7_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = L12_1.NewItemInfo
      if L13_1 then
        L13_1 = L12_1.NewItemInfo
        L13_1 = L13_1.ItemGid
        if L13_1 then
          goto lbl_68
        end
      end
      L13_1 = L12_1.OldItemData
      if L13_1 then
        L13_1 = L12_1.OldItemData
        L13_1 = L13_1.gid
      end
      ::lbl_68::
      if L13_1 then
        L14_1 = L2_1[L13_1]
        if not L14_1 then
          L2_1[L13_1] = L12_1
        else
          L14_1 = L12_1.NewItemInfo
          if L14_1 then
            L14_1 = L12_1.NewItemInfo
            L14_1 = L14_1.ModifyTimeStamp
            if L14_1 then
              goto lbl_87
            end
          end
          L14_1 = L12_1.OldItemData
          if L14_1 then
            L14_1 = L12_1.OldItemData
            L14_1 = L14_1.modifyTimeStamp
          end
          ::lbl_87::
          L15_1 = L2_1[L13_1]
          L15_1 = L15_1.NewItemInfo
          if L15_1 then
            L15_1 = L2_1[L13_1]
            L15_1 = L15_1.NewItemInfo
            L15_1 = L15_1.ModifyTimeStamp
            if L15_1 then
              goto lbl_103
            end
          end
          L15_1 = L2_1[L13_1]
          L15_1 = L15_1.OldItemData
          if L15_1 then
            L15_1 = L2_1[L13_1]
            L15_1 = L15_1.OldItemData
            L15_1 = L15_1.modifyTimeStamp
          end
          ::lbl_103::
          if L15_1 and L14_1 and L14_1 > L15_1 then
            L2_1[L13_1] = L12_1
          end
        end
      end
    end
  end
  L3_1 = 1
  L4_1 = A0_1._propChangeList
  L4_1 = #L4_1
  L5_1 = 1
  for L6_1 = L3_1, L4_1, L5_1 do
    L7_1 = A0_1._propChangeList
    L7_1 = L7_1[L6_1]
    L7_1 = L7_1.OldItemData
    if L7_1 then
      L7_1 = A0_1._propChangeList
      L7_1 = L7_1[L6_1]
      L7_1 = L7_1.OldItemData
      L7_1 = L7_1.gid
      if L7_1 then
        goto lbl_139
      end
    end
    L7_1 = A0_1._propChangeList
    L7_1 = L7_1[L6_1]
    L7_1 = L7_1.NewItemInfo
    if L7_1 then
      L7_1 = A0_1._propChangeList
      L7_1 = L7_1[L6_1]
      L7_1 = L7_1.NewItemInfo
      L7_1 = L7_1.ItemGid
    end
    ::lbl_139::
    if L7_1 then
      L8_1 = L2_1[L7_1]
      L9_1 = A0_1._propChangeList
      L9_1 = L9_1[L6_1]
      if L8_1 ~= L9_1 then
        L9_1 = A0_1
        L8_1 = A0_1._FreePropChange
        L10_1 = A0_1._propChangeList
        L10_1 = L10_1[L6_1]
        L8_1(L9_1, L10_1)
        L8_1 = A0_1._propChangeList
        L8_1[L6_1] = nil
      end
    end
  end
  L3_1 = _UPVALUE2_.table
  L3_1 = L3_1.values
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  A0_1._propChangeList = L3_1
  L3_1 = _ENV
  L4_1 = _UPVALUE1_
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE2_.ipairs
    L4_1 = A0_1._propChangeList
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = A0_1
      L8_1 = A0_1._PrintPropChange
      L10_1 = L7_1
      L11_1 = "LootingServer:_PreProcessPropChangeList [after]"
      L8_1(L9_1, L10_1, L11_1)
    end
  end
end

-- Original source =?, lines 2113-2136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_ProcessPropChangeList]
LootingServer.ProcessPropChangeList = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = {}
  L3_1 = ipairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.change_type
    L9_1 = PropChangeType
    L9_1 = L9_1.Del
    if L8_1 == L9_1 then
      L9_1 = A0_1
      L8_1 = A0_1._ProcessPropChange_Delete
      L10_1 = L7_1
      L11_1 = L2_1
      L8_1(L9_1, L10_1, L11_1)
    else
      L8_1 = L7_1.change_type
      L9_1 = PropChangeType
      L9_1 = L9_1.Move
      if L8_1 == L9_1 then
        L9_1 = A0_1
        L8_1 = A0_1._ProcessPropChange_Delete
        L10_1 = L7_1
        L11_1 = L2_1
        L8_1(L9_1, L10_1, L11_1)
      else
        L8_1 = L7_1.change_type
        L9_1 = PropChangeType
        L9_1 = L9_1.Add
        if L8_1 == L9_1 then
          L9_1 = A0_1
          L8_1 = A0_1._ProcessPropChange_Delete
          L10_1 = L7_1
          L11_1 = L2_1
          L8_1(L9_1, L10_1, L11_1)
        end
      end
    end
  end
  L3_1 = ipairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.change_type
    L9_1 = PropChangeType
    L9_1 = L9_1.Modify
    if L8_1 == L9_1 then
      L9_1 = A0_1
      L8_1 = A0_1._ProcessPropChange_Modify
      L10_1 = L7_1
      L11_1 = L2_1
      L8_1(L9_1, L10_1, L11_1)
    else
      L8_1 = L7_1.change_type
      L9_1 = PropChangeType
      L9_1 = L9_1.Move
      if L8_1 == L9_1 then
        L9_1 = A0_1
        L8_1 = A0_1._ProcessPropChange_Add
        L10_1 = L7_1
        L11_1 = L2_1
        L8_1(L9_1, L10_1, L11_1)
      else
        L8_1 = L7_1.change_type
        L9_1 = PropChangeType
        L9_1 = L9_1.Add
        if L8_1 == L9_1 then
          L9_1 = A0_1
          L8_1 = A0_1._ProcessPropChange_Add
          L10_1 = L7_1
          L11_1 = L2_1
          L8_1(L9_1, L10_1, L11_1)
        end
      end
    end
  end
  L4_1 = A0_1
  L3_1 = A0_1.AddPendingItemMoveEvents
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2206-2239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:IncrementalFetchPlayerItems]
LootingServer.IncrementalFetchPlayerItems = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L2_1 = A0_1
  L1_1 = A0_1.GetCharacterInventoryMgr
  L1_1 = L1_1(L2_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "LootingServer:IncrementalFetchPlayerItems inventoryMgr is not valid"
    L2_1(L3_1)
    return
  end
  L2_1 = {}
  L4_1 = L1_1
  L3_1 = L1_1.GetAllInventory
  L5_1 = L2_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L2_1 = L3_1
  L3_1 = {}
  L4_1 = pairs
  L5_1 = L2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.ItemGid
    L3_1[L9_1] = L8_1
  end
  L4_1 = {}
  L5_1 = pairs
  L7_1 = A0_1
  L6_1 = A0_1.GetInGameSlotTypes
  L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L6_1(L7_1)
  L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = Server
    L10_1 = L10_1.InventoryServer
    L11_1 = L10_1
    L10_1 = L10_1.GetSlot
    L12_1 = L9_1
    L14_1 = A0_1
    L13_1 = A0_1.GetSelfSlotGroup
    L13_1, L14_1, L15_1, L16_1 = L13_1(L14_1)
    L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    if L10_1 then
      L11_1 = pairs
      L13_1 = L10_1
      L12_1 = L10_1.GetItems_RefConst
      L12_1, L13_1, L14_1, L15_1, L16_1 = L12_1(L13_1)
      L11_1, L12_1, L13_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
      for L14_1, L15_1 in L11_1, L12_1, L13_1 do
        L16_1 = L15_1.gid
        L4_1[L16_1] = L15_1
      end
    end
  end
  L5_1 = L1_1.RepData
  L5_1 = L5_1.SpaceRepData
  L7_1 = A0_1
  L6_1 = A0_1._IncrementalUpdateItems
  L8_1 = L4_1
  L9_1 = L3_1
  L11_1 = A0_1
  L10_1 = A0_1.GetSelfSlotGroup
  L10_1 = L10_1(L11_1)
  L11_1 = L5_1
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
  A0_1.introDelayHandle = 0
end

-- Original source =?, lines 2345-2375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_OnNearbyPickupsDirty]
LootingServer.OnNearbyPickupsDirty = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L2_1 = {}
  L3_1 = {}
  A0_1._nearbyPickupMapping = L3_1
  L3_1 = pairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = isvalid
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 then
      L9_1 = L7_1
      L8_1 = L7_1.GetPickupItemInfo
      L8_1 = L8_1(L9_1)
      L9_1 = L8_1.ItemGid
      L2_1[L9_1] = L8_1
      L10_1 = A0_1._nearbyPickupMapping
      L10_1[L9_1] = L7_1
    end
  end
  L3_1 = {}
  L4_1 = {}
  L5_1 = ESlotType
  L5_1 = L5_1.NearbyPickups
  L4_1[1] = L5_1
  L5_1 = ipairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = Server
    L10_1 = L10_1.InventoryServer
    L11_1 = L10_1
    L10_1 = L10_1.GetSlot
    L12_1 = L9_1
    L13_1 = ESlotGroup
    L13_1 = L13_1.Nearby
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    L11_1 = pairs
    L13_1 = L10_1
    L12_1 = L10_1.GetItems_RefConst
    L12_1, L13_1, L14_1, L15_1, L16_1 = L12_1(L13_1)
    L11_1, L12_1, L13_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
    for L14_1, L15_1 in L11_1, L12_1, L13_1 do
      L16_1 = L15_1.gid
      L3_1[L16_1] = L15_1
    end
  end
  L6_1 = A0_1
  L5_1 = A0_1._PreProcessNearbySlot
  L5_1(L6_1)
  L6_1 = A0_1
  L5_1 = A0_1._IncrementalUpdateItems
  L7_1 = L3_1
  L8_1 = L2_1
  L9_1 = ESlotGroup
  L9_1 = L9_1.Nearby
  L10_1 = nil
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  L6_1 = A0_1
  L5_1 = A0_1._PostProcessNearbySlot
  L5_1(L6_1)
end

-- Original source =?, lines 2377-2420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_OnPickupContainerDirty]
LootingServer.OnPickupContainerDirty = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L3_1 = {}
  L5_1 = A1_1
  L4_1 = A1_1.GetSubPickups
  L6_1 = L3_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1 = L4_1
  L4_1 = _ENV
  L5_1 = "LootingServer:_OnPickupContainerDirty"
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = #L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = A0_1.USE_DELAY_RELOAD_CONTAINER
  if L4_1 then
    L4_1 = A1_1.InventoryGID
    if L4_1 ~= nil then
      L4_1 = _UPVALUE1_.FInventoryItemInfoSize
      L5_1 = _UPVALUE2_.math
      L5_1 = L5_1.floor
      L6_1 = _UPVALUE3_.GetConsoleVariableRefIntValue
      L7_1 = "net.MaxRepArrayMemory"
      L6_1 = L6_1(L7_1)
      L6_1 = L6_1 / L4_1
      L5_1 = L5_1(L6_1)
      L6_1 = #L3_1
      if L5_1 <= L6_1 then
        L6_1 = A1_1.InventoryGID
        A0_1._needReloadContainerGid = L6_1
      end
    end
  end
  L4_1 = {}
  L5_1 = _UPVALUE2_.pairs
  L6_1 = L3_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1.ItemGid
    L4_1[L10_1] = L9_1
    L11_1 = _ENV
    L12_1 = "LootingServer:_OnPickupContainerDirty newItemInfoDict add"
    L13_1 = L10_1
    L11_1(L12_1, L13_1)
  end
  L5_1 = {}
  L6_1 = nil
  L7_1 = _UPVALUE2_.ESlotGroup
  L7_1 = L7_1.DeadBody
  if A2_1 == L7_1 then
    L6_1 = _UPVALUE2_.DeadbodySlotTypes
  else
    L7_1 = _UPVALUE2_.ESlotGroup
    L7_1 = L7_1.Nearby
    if A2_1 == L7_1 then
      L6_1 = _UPVALUE2_.NearbySlotTypes
    else
      return
    end
  end
  L7_1 = _UPVALUE2_.ipairs
  L8_1 = L6_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = _UPVALUE2_.Server
    L12_1 = L12_1.InventoryServer
    L13_1 = L12_1
    L12_1 = L12_1.GetSlot
    L14_1 = L11_1
    L15_1 = A2_1
    L12_1 = L12_1(L13_1, L14_1, L15_1)
    L13_1 = _UPVALUE2_.pairs
    L15_1 = L12_1
    L14_1 = L12_1.GetItems_RefConst
    L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1 = L14_1(L15_1)
    L13_1, L14_1, L15_1 = L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
    for L16_1, L17_1 in L13_1, L14_1, L15_1 do
      L18_1 = L17_1.gid
      L5_1[L18_1] = L17_1
      L18_1 = _ENV
      L19_1 = "LootingServer:_OnPickupContainerDirty itemBaseDict add"
      L20_1 = L17_1.gid
      L18_1(L19_1, L20_1)
    end
  end
  L8_1 = A0_1
  L7_1 = A0_1._IncrementalUpdateItems
  L9_1 = L5_1
  L10_1 = L4_1
  L11_1 = A2_1
  L12_1 = A1_1.LootBoxRepData
  L12_1 = L12_1.SpaceRepData
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1)
end

-- Original source =?, lines 2519-2556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_CheckSwitchBagWarning]
LootingServer.CheckSwitchBagWarning = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L4_1 = A3_1.bHasCheckedBagSwitch
  if L4_1 then
    L4_1 = false
    return L4_1
  end
  A3_1.bHasCheckedBagSwitch = true
  L4_1 = A1_1.InSlot
  L5_1 = A2_1.InSlot
  if not L4_1 or not L5_1 then
    L6_1 = false
    return L6_1
  end
  L6_1 = L4_1.SlotType
  L7_1 = L5_1.SlotType
  if L6_1 == L7_1 then
    L7_1 = L4_1
    L6_1 = L4_1.IsEquipContainerSlot
    L6_1 = L6_1(L7_1)
    if L6_1 then
      goto lbl_25
    end
  end
  L6_1 = false
  do return L6_1 end
  ::lbl_25::
  L7_1 = L4_1
  L6_1 = L4_1.GetSlotGroup
  L6_1 = L6_1(L7_1)
  L8_1 = L5_1
  L7_1 = L5_1.GetSlotGroup
  L7_1 = L7_1(L8_1)
  L8_1 = 0
  L9_1 = 0
  L11_1 = A0_1
  L10_1 = A0_1.GetSelfSlotGroup
  L10_1 = L10_1(L11_1)
  if L6_1 == L10_1 then
    L10_1 = A0_1.GetGainEquipCapacityFunc
    L11_1 = A2_1
    L10_1 = L10_1(L11_1)
    L8_1 = L10_1
    L10_1 = A0_1.GetGainEquipCapacityFunc
    L11_1 = A1_1
    L10_1 = L10_1(L11_1)
    L9_1 = L10_1
  else
    L11_1 = A0_1
    L10_1 = A0_1.GetSelfSlotGroup
    L10_1 = L10_1(L11_1)
    if L7_1 == L10_1 then
      L10_1 = A0_1.GetGainEquipCapacityFunc
      L11_1 = A1_1
      L10_1 = L10_1(L11_1)
      L8_1 = L10_1
      L10_1 = A0_1.GetGainEquipCapacityFunc
      L11_1 = A2_1
      L10_1 = L10_1(L11_1)
      L9_1 = L10_1
    end
  end
  if L8_1 < L9_1 then
    L10_1 = A0_1.Events
    L10_1 = L10_1.evtSmallBag2BigBag
    L11_1 = L10_1
    L10_1 = L10_1.Invoke
    L12_1 = A3_1
    L10_1(L11_1, L12_1)
    L10_1 = true
    return L10_1
  end
  L10_1 = false
  return L10_1
end

-- Original source =?, lines 2558-2565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetGainEquipCapacityFunc]
LootingServer.GetGainEquipCapacityFunc = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = 0
  L3_1 = A0_1
  L2_1 = A0_1.GetFeature
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L2_1.GetGainEquipCapacity
    if L3_1 then
      L4_1 = L2_1
      L3_1 = L2_1.GetGainEquipCapacity
      L3_1 = L3_1(L4_1)
      L1_1 = L3_1
    end
  end
  return L1_1
end

-- Original source =?, lines 2589-2595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetInGameSlotTypes]
LootingServer.GetInGameSlotTypes = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.Get
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.IsMPMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_
    return L1_1
  else
    L1_1 = _UPVALUE2_
    return L1_1
  end
end

-- Original source =?, lines 2597-2612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetSlotTypesByGroup]
LootingServer.GetSlotTypesByGroup = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L4_1 = A0_1
  L3_1 = A0_1.GetSelfSlotGroup
  L3_1 = L3_1(L4_1)
  if A1_1 == L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.GetInGameSlotTypes
    return L3_1(L4_1)
  else
    L3_1 = ESlotGroup
    L3_1 = L3_1.DeadBody
    if A1_1 == L3_1 then
      L3_1 = DeadbodySlotTypes
      return L3_1
    else
      L3_1 = ESlotGroup
      L3_1 = L3_1.Nearby
      if A1_1 == L3_1 then
        L3_1 = EGamePickupType
        L3_1 = L3_1.SceneBox
        if A2_1 == L3_1 then
          L3_1 = {}
          L4_1 = ESlotType
          L4_1 = L4_1.NearbyContainer
          L3_1[1] = L4_1
          return L3_1
        else
          L3_1 = EGamePickupType
          L3_1 = L3_1.DropContainer
          if A2_1 == L3_1 then
            L3_1 = {}
            L4_1 = ESlotType
            L4_1 = L4_1.ChestHanging
            L5_1 = ESlotType
            L5_1 = L5_1.Bag
            L6_1 = ESlotType
            L6_1 = L6_1.ChestHangingContainer
            L7_1 = ESlotType
            L7_1 = L7_1.BagContainer
            L3_1[1] = L4_1
            L3_1[2] = L5_1
            L3_1[3] = L6_1
            L3_1[4] = L7_1
            return L3_1
          else
            L3_1 = EGamePickupType
            L3_1 = L3_1.NearbyPickups
            if A2_1 == L3_1 then
              L3_1 = {}
              L4_1 = ESlotType
              L4_1 = L4_1.NearbyPickups
              L3_1[1] = L4_1
              return L3_1
            end
          end
        end
      end
    end
  end
  L3_1 = {}
  return L3_1
end

-- Original source =?, lines 2636-2638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetVisibleSlotTypes]
LootingServer.GetVisibleSlotTypes = function(A0_1)
  local L1_1
  L1_1 = _ENV
  return L1_1
end

-- Original source =?, lines 2641-2646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetSelfSlotGroup]
LootingServer.GetSelfSlotGroup = function(A0_1)
  local L1_1
  L1_1 = bIsInCollectionRoom
  if L1_1 then
    L1_1 = _UPVALUE1_.ESlotGroup
    L1_1 = L1_1.CollectionRoom
    return L1_1
  end
  L1_1 = _UPVALUE1_.ESlotGroup
  L1_1 = L1_1.Player
  return L1_1
end

-- Original source =?, lines 2649-2661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_InitTargetSpace]
LootingServer.InitTargetSpace = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L3_1 = ipairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.SpaceType
    L9_1 = Server
    L9_1 = L9_1.InventoryServer
    L10_1 = L9_1
    L9_1 = L9_1.GetSlot
    L11_1 = L8_1
    L12_1 = A2_1
    L9_1 = L9_1(L10_1, L11_1, L12_1)
    L10_1 = L9_1.serverUpdateCount
    L11_1 = L7_1.ServerUpdateCount
    if L10_1 ~= L11_1 then
      L10_1 = _UPVALUE1_
      L11_1 = "LootingServer:_InitTargetSpace"
      L12_1 = A2_1
      L13_1 = L8_1
      L10_1(L11_1, L12_1, L13_1)
      L10_1 = L7_1.ServerUpdateCount
      L9_1.serverUpdateCount = L10_1
      L11_1 = L9_1
      L10_1 = L9_1.InitSpaceBySpaceRepData
      L12_1 = L7_1
      L10_1(L11_1, L12_1)
      L10_1 = Server
      L10_1 = L10_1.InventoryServer
      L10_1 = L10_1.Events
      L10_1 = L10_1.evtSlotSpaceChange
      L11_1 = L10_1
      L10_1 = L10_1.Invoke
      L12_1 = L9_1
      L10_1(L11_1, L12_1)
    end
  end
end

-- Original source =?, lines 2663-2666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_HideSlot]
LootingServer.HideSlot = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A1_1
  L2_1 = A1_1.InitSingleSpaceStructure
  L4_1 = 0
  L5_1 = 0
  L2_1(L3_1, L4_1, L5_1)
  A1_1.serverUpdateCount = 0
end

-- Original source =?, lines 2670-2674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_PreProcessNearbySlot]
LootingServer.PreProcessNearbySlot = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Server
  L1_1 = L1_1.InventoryServer
  L2_1 = L1_1
  L1_1 = L1_1.GetSlot
  L3_1 = ESlotType
  L3_1 = L3_1.NearbyPickups
  L4_1 = ESlotGroup
  L4_1 = L4_1.Nearby
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L2_1 = L1_1.Width
  _UPVALUE1_ = L2_1
  L3_1 = L1_1
  L2_1 = L1_1.ManualySetSlotSize
  L4_1 = L1_1.Length
  L5_1 = A0_1.NEARBY_PICKUP_MAX_HEIGHT
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 2676-2690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_PostProcessNearbySlot]
LootingServer.PostProcessNearbySlot = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = Server
  L1_1 = L1_1.InventoryServer
  L2_1 = L1_1
  L1_1 = L1_1.GetSlot
  L3_1 = ESlotType
  L3_1 = L3_1.NearbyPickups
  L4_1 = ESlotGroup
  L4_1 = L4_1.Nearby
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetBottomOfAllItems
  L2_1 = L2_1(L3_1)
  L3_1 = A0_1.NEARBY_PICKUP_HEIGHT_COMPLEMENTATION
  L3_1 = L2_1 + L3_1
  L3_1 = L3_1 + 1
  L4_1 = math
  L4_1 = L4_1.max
  L5_1 = L3_1
  L6_1 = A0_1.NEARBY_PICKUP_MIN_HEIGHT
  L4_1 = L4_1(L5_1, L6_1)
  L3_1 = L4_1
  L4_1 = L1_1.Width
  L5_1 = A0_1.NEARBY_PICKUP_MAX_HEIGHT
  if not (L4_1 >= L5_1) then
    L4_1 = L1_1.Width
    if not (L3_1 > L4_1) then
      goto lbl_42
    end
  end
  L5_1 = L1_1
  L4_1 = L1_1.ManualySetSlotSize
  L6_1 = L1_1.Length
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE1_
  if L4_1 ~= L3_1 then
    _UPVALUE1_ = L3_1
    L4_1 = Server
    L4_1 = L4_1.InventoryServer
    L4_1 = L4_1.Events
    L4_1 = L4_1.evtSlotSpaceChange
    L5_1 = L4_1
    L4_1 = L4_1.Invoke
    L6_1 = L1_1
    L4_1(L5_1, L6_1)
  end
  ::lbl_42::
end

-- Original source =?, lines 2699-2702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_InitConfigForItemInfo]
LootingServer.InitConfigForItemInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A1_1
  L2_1 = A1_1.InitConfig
  L2_1(L3_1)
  L3_1 = A1_1
  L2_1 = A1_1.RefreshHealthPackageInfo
  L4_1 = false
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2704-2707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_CreatePropChange]
LootingServer.CreatePropChange = function(A0_1)
  local L1_1, L2_1
  L1_1 = table
  L1_1 = L1_1.create
  L2_1 = 8
  L1_1 = L1_1(L2_1)
  return L1_1
end

-- Original source =?, lines 2711-2735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_ObtainPropChange]
LootingServer.ObtainPropChange = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1
  L5_1 = A0_1._propChangePool
  L6_1 = L5_1
  L5_1 = L5_1.Obtain
  L5_1 = L5_1(L6_1)
  L5_1.change_type = A1_1
  L5_1.OldItemData = A2_1
  L5_1.NewItemInfo = A3_1
  L5_1.group = A4_1
  if A2_1 and A3_1 then
    L6_1 = PropChangeType
    L6_1 = L6_1.Modify
    if A1_1 == L6_1 then
      L6_1 = table
      L6_1 = L6_1.contains
      L7_1 = ItemBase
      L7_1 = L7_1.SlotsNeedSearch
      if not L7_1 then
        L7_1 = {}
      end
      L8_1 = A3_1.AttachPosition
      L6_1 = L6_1(L7_1, L8_1)
      if L6_1 then
        L7_1 = A2_1
        L6_1 = A2_1.GetSearchState
        L6_1 = L6_1(L7_1)
        L7_1 = ItemBase
        L7_1 = L7_1.GetSearchStateByItemInfo
        L8_1 = A3_1
        L7_1 = L7_1(L8_1)
        L8_1 = ItemBase
        L8_1 = L8_1.EViewSearchState
        L8_1 = L8_1.Searching
        if L6_1 ~= L8_1 then
          L8_1 = ItemBase
          L8_1 = L8_1.EViewSearchState
          L8_1 = L8_1.SearchingByTeammate
          if L6_1 ~= L8_1 then
            goto lbl_50
          end
        end
        L8_1 = ItemBase
        L8_1 = L8_1.EViewSearchState
        L8_1 = L8_1.None
        if L7_1 == L8_1 then
          L8_1 = A3_1.ModifyTimeStamp
          A2_1.searchDoneStamp = L8_1
        end
      end
    end
    ::lbl_50::
    L7_1 = A3_1
    L6_1 = A3_1.GetCount
    L6_1 = L6_1(L7_1)
    L7_1 = A2_1.num
    if L6_1 > L7_1 then
      L5_1.bIncreaseOrDecrease = true
    else
      L7_1 = A3_1
      L6_1 = A3_1.GetCount
      L6_1 = L6_1(L7_1)
      L7_1 = A2_1.num
      if L6_1 < L7_1 then
        L5_1.bIncreaseOrDecrease = false
      end
    end
  end
  return L5_1
end

-- Original source =?, lines 2737-2739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_FreePropChange]
LootingServer.FreePropChange = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1._propChangePool
  L3_1 = L2_1
  L2_1 = L2_1.Free
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2742-2749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_AddPropChangeToList]
LootingServer.AddPropChangeToList = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if A1_1 then
    L2_1 = _ENV
    L3_1 = _UPVALUE1_
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1._PrintPropChange
      L4_1 = A1_1
      L5_1 = "LootingServer:_AddPropChangeToList"
      L2_1(L3_1, L4_1, L5_1)
    end
    L2_1 = _UPVALUE2_.table
    L2_1 = L2_1.insert
    L3_1 = A0_1._propChangeList
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 2751-2760.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_PrintPropChange]
LootingServer.PrintPropChange__L2751_2760 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = A1_1.NewItemInfo
  if L3_1 then
    L3_1 = tostring
    L4_1 = _UPVALUE1_.GetItemName
    L5_1 = tonumber
    L6_1 = A1_1.NewItemInfo
    L7_1 = L6_1
    L6_1 = L6_1.GetIdName
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    L5_1, L6_1, L7_1, L8_1 = L5_1(L6_1, L7_1, L8_1)
    L4_1, L5_1, L6_1, L7_1, L8_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
    L4_1 = _UPVALUE2_
    L5_1 = A2_1
    L6_1 = _UPVALUE3_
    L7_1 = A1_1.change_type
    L6_1 = L6_1(L7_1)
    L7_1 = L3_1
    L8_1 = A1_1.NewItemInfo
    L8_1 = L8_1.ItemGid
    if not L8_1 then
      L8_1 = 0
    end
    L4_1(L5_1, L6_1, L7_1, L8_1)
  else
    L3_1 = A1_1.OldItemData
    if L3_1 ~= nil then
      L3_1 = _UPVALUE2_
      L4_1 = A2_1
      L5_1 = _UPVALUE3_
      L6_1 = A1_1.change_type
      L5_1 = L5_1(L6_1)
      L6_1 = A1_1.OldItemData
      L6_1 = L6_1.name
      if not L6_1 then
        L6_1 = "none"
      end
      L7_1 = A1_1.OldItemData
      L7_1 = L7_1.gid
      if not L7_1 then
        L7_1 = 0
      end
      L3_1(L4_1, L5_1, L6_1, L7_1)
    else
      L3_1 = _UPVALUE2_
      L4_1 = A2_1
      L5_1 = _UPVALUE3_
      L6_1 = A1_1.change_type
      L5_1, L6_1, L7_1, L8_1 = L5_1(L6_1)
      L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
    end
  end
end

-- Original source =?, lines 2910-2916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetCharacterInventoryMgr]
LootingServer.GetCharacterInventoryMgr = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._cachedData
  L1_1 = L1_1.InvMgr
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.GetCharacterInventoryMgr
    L2_1 = L2_1(L3_1)
    L1_1 = L2_1
  end
  return L1_1
end

-- Original source =?, lines 2918-2921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_OnRoleLoadChanged]
LootingServer.OnRoleLoadChanged = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Server
  L1_1 = L1_1.InventoryServer
  L2_1 = L1_1
  L1_1 = L1_1.GetAllCarryItemsWeight
  L1_1 = L1_1(L2_1)
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.CheckLoadState
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2923-2940.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:CheckLootObjHasUnSearchedItem]
LootingServer.CheckLootObjHasUnSearchedItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L2_1 = A0_1
  L1_1 = A0_1.GetCurrentInteractingBox
  L1_1 = L1_1(L2_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.GetSlotGroupByLootObj
    L4_1 = L1_1
    L2_1 = L2_1(L3_1, L4_1)
    L4_1 = A0_1
    L3_1 = A0_1.GetSlotTypesByGroup
    L5_1 = L2_1
    L7_1 = A0_1
    L6_1 = A0_1.GetCurrentInteractorType
    L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L6_1(L7_1)
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L4_1 = pairs
    L5_1 = L3_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = table
      L9_1 = L9_1.contains
      L10_1 = ItemBase
      L10_1 = L10_1.SlotsNeedSearch
      L11_1 = L8_1
      L9_1 = L9_1(L10_1, L11_1)
      if L9_1 then
        L9_1 = Server
        L9_1 = L9_1.InventoryServer
        L10_1 = L9_1
        L9_1 = L9_1.GetSlot
        L11_1 = L8_1
        L12_1 = L2_1
        L9_1 = L9_1(L10_1, L11_1, L12_1)
        L10_1 = pairs
        L12_1 = L9_1
        L11_1 = L9_1.GetItems_RefConst
        L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L11_1(L12_1)
        L10_1, L11_1, L12_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          if L14_1 then
            L16_1 = L14_1
            L15_1 = L14_1.IsSearched
            L15_1 = L15_1(L16_1)
            if not L15_1 then
              L15_1 = true
              return L15_1
            end
          end
        end
      end
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 2942-2966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:IncrementalUpdateOBPlayerData]
LootingServer.IncrementalUpdateOBPlayerData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetOBInvMgr
  L1_1 = L1_1(L2_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L2_1 = {}
  L3_1 = pairs
  L4_1 = L1_1.InventoryItemArray
  L4_1 = L4_1.Items
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.ItemGid
    L2_1[L8_1] = L7_1
  end
  L3_1 = {}
  L4_1 = pairs
  L6_1 = A0_1
  L5_1 = A0_1.GetInGameSlotTypes
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L5_1(L6_1)
  L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = Server
    L9_1 = L9_1.InventoryServer
    L10_1 = L9_1
    L9_1 = L9_1.GetSlot
    L11_1 = L8_1
    L13_1 = A0_1
    L12_1 = A0_1.GetSelfSlotGroup
    L12_1, L13_1, L14_1, L15_1 = L12_1(L13_1)
    L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
    if L9_1 then
      L10_1 = pairs
      L12_1 = L9_1
      L11_1 = L9_1.GetItems_RefConst
      L11_1, L12_1, L13_1, L14_1, L15_1 = L11_1(L12_1)
      L10_1, L11_1, L12_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
      for L13_1, L14_1 in L10_1, L11_1, L12_1 do
        L15_1 = L14_1.gid
        L3_1[L15_1] = L14_1
      end
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1._IncrementalUpdateItems
  L6_1 = L3_1
  L7_1 = L2_1
  L9_1 = A0_1
  L8_1 = A0_1.GetSelfSlotGroup
  L8_1 = L8_1(L9_1)
  L9_1 = L1_1.InventoryRepData
  L9_1 = L9_1.SpaceRepData
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 2968-2989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:UpdateOBKeyChainData]
LootingServer.UpdateOBKeyChainData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetOBInvMgr
  L1_1 = L1_1(L2_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_
  L3_1 = "LootingServer:UpdateOBKeyChainData"
  L2_1(L3_1)
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSlot
  L4_1 = ESlotType
  L4_1 = L4_1.KeyChainContainer
  L6_1 = A0_1
  L5_1 = A0_1.GetSelfSlotGroup
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L5_1(L6_1)
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.ResetSlot
    L3_1(L4_1)
  end
  L3_1 = L1_1.InventoryItemArray
  L3_1 = L3_1.Items
  L4_1 = pairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.AttachPosition
    L10_1 = ESlotType
    L10_1 = L10_1.KeyChain
    if L9_1 == L10_1 then
      L9_1 = Server
      L9_1 = L9_1.InventoryServer
      L10_1 = L9_1
      L9_1 = L9_1.GetSlot
      L11_1 = ESlotType
      L11_1 = L11_1.KeyChain
      L13_1 = A0_1
      L12_1 = A0_1.GetSelfSlotGroup
      L12_1, L13_1 = L12_1(L13_1)
      L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
      L11_1 = A0_1
      L10_1 = A0_1.CreateItemData
      L12_1 = L8_1
      L13_1 = L9_1
      L10_1(L11_1, L12_1, L13_1)
      L10_1 = Server
      L10_1 = L10_1.InventoryServer
      L11_1 = L10_1
      L10_1 = L10_1.GetRefContainerSlot
      L12_1 = L9_1
      L10_1 = L10_1(L11_1, L12_1)
      L12_1 = L10_1
      L11_1 = L10_1.InitKeyChainStructFromItemInfo
      L13_1 = L8_1
      L11_1(L12_1, L13_1)
      break
    end
  end
end

-- Original source =?, lines 2991-2999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:FullUpdateOBLootingData]
LootingServer.FullUpdateOBLootingData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetOBInvMgr
  L1_1 = L1_1(L2_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetCurrentOBPickupType
  L2_1 = L2_1(L3_1)
  L4_1 = A0_1
  L3_1 = A0_1.GetCurrentOBLootObj
  L3_1 = L3_1(L4_1)
  L5_1 = A0_1
  L4_1 = A0_1.InitPickupDatas
  L6_1 = L2_1
  L7_1 = {}
  L8_1 = L3_1
  L7_1[1] = L8_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 3001-3015.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetCurrentOBPickupType]
LootingServer.GetCurrentOBPickupType = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.GetCurrentOBLootObj
  L1_1 = L1_1(L2_1)
  L2_1 = nil
  L3_1 = isvalid
  L4_1 = L1_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = L1_1.GetLootObjType
    if L3_1 then
      L4_1 = L1_1
      L3_1 = L1_1.GetLootObjType
      L3_1 = L3_1(L4_1)
      L4_1 = _UPVALUE1_.ELootObjType_OpenBox
      if L3_1 == L4_1 then
        L4_1 = EGamePickupType
        L2_1 = L4_1.SceneBox
      else
        L4_1 = _UPVALUE1_.ELootObjType_SceneContainer
        if L3_1 == L4_1 then
          L4_1 = EGamePickupType
          L2_1 = L4_1.DropContainer
        else
          L4_1 = _UPVALUE1_.ELootObjType_DeadBody
          if L3_1 == L4_1 then
            L4_1 = EGamePickupType
            L2_1 = L4_1.NearbyDeadBody
          end
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 3017-3022.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetCurrentOBLootObj]
LootingServer.GetCurrentOBLootObj = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetOBInvMgr
  L1_1 = L1_1(L2_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = isvalid
    L3_1 = L1_1.LootingObj
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = L1_1.LootingObj
      return L2_1
    end
  end
end

-- Original source =?, lines 3024-3034.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:IsArena]
LootingServer.IsArena = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.Get
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.IsArena
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.MatchServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMatchModeInfo
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.game_rule
    L3_1 = _UPVALUE1_.MatchGameRule
    L3_1 = L3_1.ArenaGameRule
    if L2_1 == L3_1 then
      L2_1 = true
      return L2_1
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 3040-3061.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_TrySendNightVisionInfo]
LootingServer.TrySendNightVisionInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1._hasSendNightInfo
  if L1_1 then
    return
  end
  L1_1 = Server
  L1_1 = L1_1.MatchServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMatchModeInfo
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.sub_mode
    L3_1 = MatchSubMode
    L3_1 = L3_1.SOLNight
    if L2_1 ~= L3_1 then
      L2_1 = L1_1.sub_mode
      L3_1 = MatchSubMode
      L3_1 = L3_1.HighYieldSOLNight
      if L2_1 ~= L3_1 then
        L2_1 = L1_1.sub_mode
        L3_1 = MatchSubMode
        L3_1 = L3_1.VeryHighYieldSOLNight
        if L2_1 ~= L3_1 then
          L2_1 = L1_1.sub_mode
          L3_1 = MatchSubMode
          L3_1 = L3_1.ExtremeHighYieldSOLNight
          if L2_1 ~= L3_1 then
            return
          end
        end
      end
    end
  end
  L2_1 = A0_1._cachedData
  L2_1 = L2_1.InvMgr
  L3_1 = isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = UGameplayStatics
    L3_1 = L3_1.GetPlayerController
    L4_1 = GetGameInstance
    L4_1 = L4_1()
    L5_1 = 0
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = isvalid
    L5_1 = L3_1
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L5_1 = L3_1
      L4_1 = L3_1.GetPawn
      L4_1 = L4_1(L5_1)
      L5_1 = isvalid
      L6_1 = L4_1
      L5_1 = L5_1(L6_1)
      if L5_1 then
        L5_1 = Timer
        L5_1 = L5_1.DelayCall
        L6_1 = 1
        L7_1 = A0_1._SendNightVisionInfo
        L8_1 = A0_1
        L5_1(L6_1, L7_1, L8_1)
        A0_1._hasSendNightInfo = true
      end
    end
  end
end

-- Original source =?, lines 3063-3071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:_SendNightVisionInfo]
LootingServer.SendNightVisionInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1._cachedData
  L1_1 = L1_1.InvMgr
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.GetPlayerSettlementComponent
    L2_1 = L2_1(L3_1)
    L3_1 = isvalid
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L4_1 = L2_1
      L3_1 = L2_1.ClientSendEventState
      L5_1 = _UPVALUE1_.CarryInEquipmentValue
      L6_1 = L1_1.RepData
      L6_1 = L6_1.StartupEquipmentValue
      L3_1(L4_1, L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 3074-3082.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:IsAllowOutGameTeammatesOBInventory]
LootingServer.IsAllowOutGameTeammatesOBInventory = function(A0_1)
  local L1_1
  L1_1 = IsInTestMap
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE2_.Get
    L1_1 = L1_1()
    L1_1 = L1_1.bLootingVisible
    return L1_1
  end
  L1_1 = _UPVALUE3_.Get
  L1_1 = L1_1()
  L1_1 = L1_1.bLootingVisible
  return L1_1
end

-- Original source =?, lines 3084-3086.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetOBPlayerUin]
LootingServer.GetOBPlayerUin = function(A0_1)
  local L1_1
  L1_1 = A0_1._obPlayerUin
  return L1_1
end

-- Original source =?, lines 3088-3090.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:SetOBPlayerUin]
LootingServer.SetOBPlayerUin = function(A0_1, A1_1)
  A0_1._obPlayerUin = A1_1
end

-- Original source =?, lines 3092-3094.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LootingServer][string:GetOBLootObjUnqiueID]
LootingServer.GetOBLootObjUnqiueID = function(A0_1)
  local L1_1
  L1_1 = A0_1._obLootObjUniqueID
  return L1_1
end

return LootingServer
