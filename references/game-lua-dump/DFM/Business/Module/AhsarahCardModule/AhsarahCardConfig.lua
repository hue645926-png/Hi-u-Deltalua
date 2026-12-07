-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AhsarahCardModule.AhsarahCardConfig
-- Debug source: @AhsarahCardConfig.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AhsarahCardModule/AhsarahCardConfig.lua
-- Native chunk: module_bytecode/000167_AhsarahCardConfig.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAhsarahCard)
local Config = {}
UITable[UIName2ID.AhsarahCardMainPanel] = {
  UILayer = EUILayer.Stack,
  LuaPath = "DFM.Business.Module.AhsarahCardModule.UI.AhsarahCardMainPanel",
  BPKey = "WBP_AhsarahCard_Main",
  Anim = {
    FlowInAni = "WBP_AhsarahCard_Main_in",
    FlowOutAni = "WBP_AhsarahCard_Main_out"
  },
  SubUIs = {
    UIName2ID.AhsarahCardMainItem
  },
  ReConfig = {IsPoolEnable = true}
}
UITable[UIName2ID.AhsarahCardMainItem] = {
  UILayer = EUILayer.Sub,
  LuaPath = "DFM.Business.Module.AhsarahCardModule.UI.AhsarahCardMainItem",
  BPKey = "WBP_AhsarahCard_Main_Item"
}
Config.evtPokerListRefreshed = LuaEvent:NewIns("AhsarahCard.evtPokerListRefreshed")
Config.evtSortModeChanged = LuaEvent:NewIns("AhsarahCard.evtSortModeChanged")
Config.evtPageIndexChanged = LuaEvent:NewIns("AhsarahCard.evtPageIndexChanged")
Config.evtMgmtModeChanged = LuaEvent:NewIns("AhsarahCard.evtMgmtModeChanged")
Config.evtPokerRemovedFromBox = LuaEvent:NewIns("AhsarahCard.evtPokerRemovedFromBox")
Config.evtPokerPutSuccess = LuaEvent:NewIns("AhsarahCard.evtPokerPutSuccess")
Config.evtPokerPutFailed = LuaEvent:NewIns("AhsarahCard.evtPokerPutFailed")
Config.evtPokerCountChanged = LuaEvent:NewIns("AhsarahCard.evtPokerCountChanged")
Config.Tips = {
  SpaceNotEnough = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SpaceNotEnough", "空间不足，整理后再试"),
  SafeboxExpired = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SafeboxExpired", "安全箱权限过期，请记得更换"),
  NeedFullDeck = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_NeedFullDeck", "集满一副牌才能打牌"),
  PutSuccess = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_PutSuccess", "已放入牌盒"),
  PutFailed = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_PutFailed", "放入失败，请重试"),
  BoxFull = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_BoxFull", "牌盒已满，无法放入"),
  NotPokerCard = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_NotPokerCard", "该物品不是扑克牌"),
  RemoveFromBox = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_RemoveFromBox", "已从牌盒取出"),
  RemoveFailed = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_RemoveFailed", "移出失败，请重试")
}
Config.Loc = {
  Title = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_Title", "扑克牌盒"),
  CapacityLabel = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_CapacityLabel", "牌盒容量"),
  BatchRemove = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_BatchRemove", "批量移出"),
  EndManagement = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_EndManagement", "结束管理"),
  DefaultSortLabel = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_DefaultSortLabel", "按数字升序"),
  RemoveTip = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_RemoveTip", "移出牌盒"),
  GuideHint = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_GuideHint", "在局外拖拽扑克牌，可放入牌盒"),
  MovedToFormat = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_MovedToFormat", "{pokerName}已移至{containerName}")
}
Config.EContainerType = {
  Depot = 1,
  Bag = 2,
  ChestHanging = 3,
  Pocket = 4,
  SafeBox = 5
}
Config.ContainerPriorityOrder = {
  Config.EContainerType.Depot,
  Config.EContainerType.Bag,
  Config.EContainerType.ChestHanging,
  Config.EContainerType.Pocket,
  Config.EContainerType.SafeBox
}
Config.ContainerSlotTypeMap = {
  [Config.EContainerType.Depot] = ESlotType.BagSpaceContainer,
  [Config.EContainerType.Bag] = ESlotType.BagContainer,
  [Config.EContainerType.ChestHanging] = ESlotType.ChestHangingContainer,
  [Config.EContainerType.Pocket] = ESlotType.Pocket,
  [Config.EContainerType.SafeBox] = ESlotType.SafeBoxContainer
}
Config.ContainerNameMap = {
  [Config.EContainerType.Depot] = NSLOCTEXT("InventoryModule", "Lua_InventoryDepository", "仓库"),
  [Config.EContainerType.Bag] = NSLOCTEXT("InventoryModule", "Lua_InventoryBag", "背包"),
  [Config.EContainerType.ChestHanging] = NSLOCTEXT("InventoryModule", "Lua_InventoryChestHanging", "胸挂"),
  [Config.EContainerType.Pocket] = NSLOCTEXT("InventoryModule", "Lua_InventorySlotName_Pocket", "口袋"),
  [Config.EContainerType.SafeBox] = NSLOCTEXT("InventoryModule", "Lua_InventorySafeBox", "安全箱")
}
Config.POKER_ID_MIN = 15209500001
Config.POKER_ID_MAX = 15209500054
Config.POKER_BOX_ID = 15209500055
Config.POKER_TOTAL = 54

function Config.IsPokerCard(itemId)
  if itemId == nil then
    return false
  end
  return itemId >= Config.POKER_ID_MIN and itemId <= Config.POKER_ID_MAX
end

function Config.IsPokerBox(itemId)
  if itemId == nil then
    return false
  end
  return itemId == Config.POKER_BOX_ID
end

Config.PAGE_LAYOUT = {
  15,
  13,
  13,
  13
}
Config.TOTAL_PAGES = 4
Config.ESuit = {
  Spade = 1,
  Heart = 2,
  Club = 3,
  Diamond = 4,
  Joker = 5
}
Config.SuitNameMap = {
  [Config.ESuit.Spade] = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SuitSpade", "黑桃"),
  [Config.ESuit.Heart] = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SuitHeart", "红桃"),
  [Config.ESuit.Club] = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SuitClub", "梅花"),
  [Config.ESuit.Diamond] = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SuitDiamond", "方块"),
  [Config.ESuit.Joker] = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SuitJoker", "王牌")
}
Config.SUIT_COUNT = 4
Config.CARDS_PER_SUIT = 13
Config.BOX_MAX_COUNT = Config.POKER_TOTAL
Config.ESortMode = {
  NumberAsc = 1,
  NumberDesc = 2,
  BySuitAsc = 3,
  BySuitDesc = 4
}
Config.DEFAULT_SORT_MODE = Config.ESortMode.NumberAsc
Config.SortModeLabels = {
  [Config.ESortMode.NumberAsc] = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SortNumberAsc", "按数字升序"),
  [Config.ESortMode.NumberDesc] = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SortNumberDesc", "按数字降序"),
  [Config.ESortMode.BySuitAsc] = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SortBySuitAsc", "按花色升序"),
  [Config.ESortMode.BySuitDesc] = NSLOCTEXT("AhsarahCardModule", "Lua_AhsarahCard_SortBySuitDesc", "按花色降序")
}
Config.SortDropDownItems = {
  Config.ESortMode.NumberAsc,
  Config.ESortMode.NumberDesc,
  Config.ESortMode.BySuitAsc,
  Config.ESortMode.BySuitDesc
}
Config.SUIT_SORT_OFFSET_ORDER = {
  1,
  3,
  0,
  2
}
Config.MGMT_TOGGLE_DEBOUNCE_SEC = 0.3
Config.MGMT_BG_TIMEOUT_SEC = 30
Config.SAFEBOX_EXPIRED_TIPS_GAP_SEC = 0.5
Config.MULTI_TOAST_INTERVAL_SEC = 0.2
Config.REMOVE_TIMEOUT_SEC = 2.0
return Config
