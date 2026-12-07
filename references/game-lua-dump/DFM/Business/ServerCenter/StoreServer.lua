-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.StoreServer
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoreServer = {}

-- Original source =?, lines 27-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:Ctor]
StoreServer.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  A0_1.has_cur_special_back = false
  A0_1.recharge_open = true
  L1_1 = {}
  A0_1._storeItemList = L1_1
  L1_1 = {}
  A0_1._storeItemIdDic = L1_1
  L1_1 = {}
  A0_1.DictStoreHotRecommendItems = L1_1
  L1_1 = {}
  A0_1.DictStoreMallGiftItems = L1_1
  L1_1 = {}
  A0_1.DictStoreLotteryItems = L1_1
  L1_1 = {}
  A0_1.DictStoreBHDItems = L1_1
  L1_1 = {}
  A0_1.DictStoreSpecialBackItems = L1_1
  L1_1 = {}
  A0_1.DictStoreLotteryProbDistributionItems = L1_1
  L1_1 = {}
  A0_1.lottery_records = L1_1
  L1_1 = {}
  A0_1.DictStoreRedDot = L1_1
  L1_1 = {}
  A0_1.pv_play_list = L1_1
  L1_1 = {}
  A0_1.ThemeConfigDatas = L1_1
  L1_1 = {}
  A0_1.TabName2SubTabCnt = L1_1
  L1_1 = {}
  A0_1.TabName2TabCnt = L1_1
  L1_1 = {}
  A0_1.TabCnt2TabId = L1_1
  L1_1 = {}
  A0_1.TabCnt2TabName = L1_1
  L1_1 = {}
  A0_1.Id2JumpPage = L1_1
  L1_1 = {}
  A0_1.TabCnt2GoodsId = L1_1
  A0_1.currentLotteryId = nil
  L1_1 = {}
  A0_1.LuckNestRandomData = L1_1
  A0_1.bStaffLotteryMainUIOpened = false
  A0_1._bFlagNtfFlexiblePaymentLimitRestore = false
  L1_1 = {}
  A0_1._lotteryPoolId2BoxInfos = L1_1
  L1_1 = {}
  A0_1._lotteryRedDotKey2LotteryID = L1_1
  L1_1 = {}
  A0_1.ReddotChildNodes = L1_1
  A0_1._recommendTabId = 1
  A0_1._showMandelExchange = true
  A0_1.timeLimitComsumeCouponId = nil
  A0_1._inStore = false
  A0_1._isInWeaponSkinSale = false
  A0_1._needRefreshCount = 0
  A0_1._inStoreRefreshProcess = false
  A0_1._lastGetDataTime = 0
  A0_1._lastGetDataMidnightTime = 0
  A0_1._isDataChanged = false
  A0_1.hasSetReddotTreeFirstTime = false
  A0_1.needRefreshInfoFirstTime = true
  L1_1 = {}
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreDataChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreDataChanged = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreBuySuc"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreBuySuc = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreBoxItem"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreBoxItem = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtBoxItemGetId"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtBoxItemGetId = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreMandelLotteryItemBuyChange"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreMandelLotteryItemBuyChange = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreMandelLotteryItemBuyFailed"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreMandelLotteryItemBuyFailed = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreBuyRecordUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreBuyRecordUpdate = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreBuyHotRecommendationSuc"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreBuyHotRecommendationSuc = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreBuyMallGiftSuc"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreBuyMallGiftSuc = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreBuyMarketSuc"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreBuyMarketSuc = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreBuyMarketUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreBuyMarketUpdate = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreOpenBoxSuccess"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreOpenBoxSuccess = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreDataRefresh"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreDataRefresh = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreReddotChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreReddotChanged = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreLotteryInfoUpdated"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreLotteryInfoUpdated = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreMandelDrawDataUpdated"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreMandelDrawDataUpdated = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreMandelUpRewardChooseResult"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreMandelUpRewardChooseResult = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreFlexiblePaymentLimitRestoreNtf"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreFlexiblePaymentLimitRestoreNtf = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreBuyLuckyNestUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreBuyLuckyNestUpdate = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreBuyLuckyNestSuc"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreBuyLuckyNestSuc = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreTabNumChange"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreTabNumChange = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evStoreLuckNestSave"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evStoreLuckNestSave = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evStoreRefreshLN"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evStoreRefreshLN = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evStoreNextRefreshTimeLN"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evStoreNextRefreshTimeLN = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evStoreBackBtnHide"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evStoreBackBtnHide = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreRefresh"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreRefresh = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreHasRefreshed"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreHasRefreshed = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "StoreServer.evtStoreHasRefreshed"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStoreComsumeTicketsRefreshed = L2_1
  A0_1.Events = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreMainTab"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._StoreMainTab = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreSubTab"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._StoreSubTab = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "CurrencyConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._currencyConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreLottery"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._storeLottertClientConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "ThemeTabConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._themeConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "StoreLottery"
  L4_1 = A0_1.OnReloadLocalStoreLotteryTable
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._hotfixTokenStoreLottery = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "LotteryProbDistribution"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._lotteryProbDistributionClientConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "LotteryBoxConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._lotteryBoxConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "LotteryBoxPropConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._lotteryBoxPropConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreHotRecommendation"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._StoreHotRecommendation = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreMallGiftConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._StoreMallGiftConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "SpecialItemBuyConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._SpecialItemBuyConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreBHDConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._StoreBHDConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreSpecialBackConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._StoreSpecialBackConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreSeasonSpecialConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._StoreSeasonSpecialConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "AlphaCardBundle"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._AlphaCardBundle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreCashAreaDiff"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._StoreCashAreaDiff = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "LotteryBoxGroupConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._lotteryBoxGroupConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "LotteryBoxGroupConfig"
  L4_1 = A0_1.OnReloadLocalLotteryBoxGroupConfigTable
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._hotfixTokenStoreLotteryBoxGroupConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "FreeMandelBrick"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._FreeMandelBrickConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "FreeMandelBrick"
  L4_1 = A0_1.OnReloadLocalFreeMandelBrickConfigTable
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._hotfixTokenFreeMandelBrickConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "GameItem"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._GameItemConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "PaymentRestriction"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._PaymentRestrictionConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "LuckyNestEventReward"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._LuckyNestEventRewardConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "LuckyNestGoodsBack"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._LuckyNestGoodsBackConfig = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "LuckyNestEventProb"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._LuckyNestEventProb = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "PropCombinationConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._PropCombinationConfig = L1_1
end

-- Original source =?, lines 181-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OnInitServer]
StoreServer.OnInitServer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreItem"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._storeClientConfig = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.ModuleUnlockServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtSwitchMoudleUnlock
  L4_1 = A0_1.RefreshReddotData
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 187-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:RefreshReddotData]
StoreServer.RefreshReddotData = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = SwitchModuleID
  L2_1 = L2_1.ModuleShop
  if A1_1 == L2_1 then
    L2_1 = A0_1.Events
    L2_1 = L2_1.evtStoreReddotChanged
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L2_1(L3_1)
  end
end

-- Original source =?, lines 192-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OnDestroyServer]
StoreServer.OnDestroyServer = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._hotfixTokenStoreLottery
  L1_1(L2_1, L3_1)
  A0_1._hotfixTokenStoreLottery = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._hotfixTokenStoreLotteryBoxGroupConfig
  L1_1(L2_1, L3_1)
  A0_1._hotfixTokenStoreLotteryBoxGroupConfig = nil
  L2_1 = A0_1
  L1_1 = A0_1.RemoveAllLuaEvent
  L1_1(L2_1)
end

-- Original source =?, lines 201-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:FetchServerData]
StoreServer.FetchServerData = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  if not A1_1 then
    A1_1 = false
  end
  L3_1 = Facade
  L3_1 = L3_1.ClockManager
  L4_1 = L3_1
  L3_1 = L3_1.GetLocalTimestamp
  L3_1 = L3_1(L4_1)
  A0_1._lastGetDataTime = L3_1
  L3_1 = TimeUtil
  L3_1 = L3_1.GetNextLocalMidnightUTCUsingClockManager
  L3_1 = L3_1()
  A0_1._lastGetDataMidnightTime = L3_1
  L3_1 = _UPVALUE1_
  L4_1 = "StoreServer:FetchServerData _lastGetDataTime: "
  L5_1 = A0_1._lastGetDataTime
  L3_1(L4_1, L5_1)
  if A1_1 == true then
    L3_1 = A0_1._inStoreRefreshProcess
    L3_1 = not L3_1
    if L3_1 == true then
      A0_1._needRefreshCount = 0
      A0_1._inStoreRefreshProcess = true
  end
  else
    A1_1 = false
  end
  L4_1 = A0_1
  L3_1 = A0_1.SendShopNewGetConfigReq
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.SendShopGetBuyRecordReq
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.SendShopGetThemeBundleTimeConfigReq
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.SendShopGetLuckyNestConfigReq
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OnLoadingLogin2Frontend]
StoreServer.OnLoadingLogin2Frontend = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1.FetchServerData
  L4_1 = nil
  L5_1 = 1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OnLoadingGame2Frontend]
StoreServer.OnLoadingGame2Frontend = function(A0_1, A1_1)
  local L2_1, L3_1
  L3_1 = A0_1
  L2_1 = A0_1.FetchServerData
  L2_1(L3_1)
end

-- Original source =?, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OnLoadingFrontend2Game]
StoreServer.OnLoadingFrontend2Game = function(A0_1, A1_1)
  local L2_1, L3_1
  L3_1 = A0_1
  L2_1 = A0_1._InternalResetDatas
  L2_1(L3_1)
end

-- Original source =?, lines 236-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLastGetDataAndMidNightTime]
StoreServer.GetLastGetDataAndMidNightTime = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "StoreServer:GetLastGetDataTime _lastGetDataTime, _lastGetDataMidnightTime "
  L3_1 = A0_1._lastGetDataTime
  L4_1 = A0_1._lastGetDataMidnightTime
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = A0_1._lastGetDataTime
  L2_1 = A0_1._lastGetDataMidnightTime
  return L1_1, L2_1
end

-- Original source =?, lines 241-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetLastDataTime]
StoreServer.SetLastDataTime = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.ClockManager
  L2_1 = L1_1
  L1_1 = L1_1.GetLocalTimestamp
  L1_1 = L1_1(L2_1)
  A0_1._lastGetDataTime = L1_1
  L1_1 = TimeUtil
  L1_1 = L1_1.GetNextLocalMidnightUTCUsingClockManager
  L1_1 = L1_1()
  A0_1._lastGetDataMidnightTime = L1_1
  L1_1 = _UPVALUE1_
  L2_1 = "StoreServer:SetLastDataTime _lastGetDataTime, _lastGetDataMidnightTime "
  L3_1 = A0_1._lastGetDataTime
  L4_1 = A0_1._lastGetDataMidnightTime
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetShopSpecialBackRefreshTime]
StoreServer.GetShopSpecialBackRefreshTime = function(A0_1)
  local L1_1
  L1_1 = A0_1.next_special_back_refresh_time
  return L1_1
end

-- Original source =?, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsShopSpecialBackOpen]
StoreServer.IsShopSpecialBackOpen = function(A0_1)
  local L1_1
  L1_1 = A0_1.has_cur_special_back
  return L1_1
end

-- Original source =?, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetShopSpecialBackConfig]
StoreServer.GetShopSpecialBackConfig = function(A0_1)
  local L1_1
  L1_1 = A0_1.specialback_config
  return L1_1
end

-- Original source =?, lines 259-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetSpecialBackDataByID]
StoreServer.GetSpecialBackDataByID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1.DictStoreSpecialBackItems
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.RewardItem
    if L8_1 == A1_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 270-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetSpecialBackDatas]
StoreServer.GetSpecialBackDatas = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1.DictStoreSpecialBackItems
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L1_1
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
  end
  return L1_1
end

-- Original source =?, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OnReloadLocalStoreLotteryTable]
StoreServer.OnReloadLocalStoreLotteryTable = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "StoreLottery"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._storeLottertClientConfig = L1_1
end

-- Original source =?, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OnReloadLocalLotteryBoxGroupConfigTable]
StoreServer.OnReloadLocalLotteryBoxGroupConfigTable = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "LotteryBoxGroupConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._lotteryBoxGroupConfig = L1_1
end

-- Original source =?, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OnReloadLocalFreeMandelBrickConfigTable]
StoreServer.OnReloadLocalFreeMandelBrickConfigTable = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "FreeMandelBrick"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._FreeMandelBrickConfig = L1_1
end

-- Original source =?, lines 292-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetHotRecommendationDatas]
StoreServer.GetHotRecommendationDatas = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1.DictStoreHotRecommendItems
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.IsSeasonSpecial
    if L7_1 == 1 then
      L8_1 = A0_1
      L7_1 = A0_1.GetGetSeasonSpecialNeedShow
      L9_1 = L6_1.TabId
      L7_1 = L7_1(L8_1, L9_1)
      if L7_1 == true then
        L7_1 = table
        L7_1 = L7_1.insert
        L8_1 = L1_1
        L9_1 = L6_1
        L7_1(L8_1, L9_1)
    end
    else
      L7_1 = L6_1.IsCollaboration
      if L7_1 == 0 then
        L7_1 = Facade
        L7_1 = L7_1.ClockManager
        L8_1 = L7_1
        L7_1 = L7_1.GetLocalTimestamp
        L7_1 = L7_1(L8_1)
        L8_1 = L6_1.OfflineTime
        L7_1 = L7_1 - L8_1
        L8_1 = Facade
        L8_1 = L8_1.ClockManager
        L9_1 = L8_1
        L8_1 = L8_1.GetLocalTimestamp
        L8_1 = L8_1(L9_1)
        L9_1 = L6_1.OnlineTime
        L8_1 = L8_1 - L9_1
        if L7_1 < 0 and 0 < L8_1 then
          L9_1 = table
          L9_1 = L9_1.insert
          L10_1 = L1_1
          L11_1 = L6_1
          L9_1(L10_1, L11_1)
        end
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 311-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetCollabBundleInfo]
StoreServer.GetCollabBundleInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1.DictStoreHotRecommendItems
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.IsCollaboration
    L8_1 = A0_1.themeId
    if L7_1 == L8_1 then
      L7_1 = Facade
      L7_1 = L7_1.ClockManager
      L8_1 = L7_1
      L7_1 = L7_1.GetLocalTimestamp
      L7_1 = L7_1(L8_1)
      L8_1 = L6_1.OfflineTime
      L7_1 = L7_1 - L8_1
      L8_1 = Facade
      L8_1 = L8_1.ClockManager
      L9_1 = L8_1
      L8_1 = L8_1.GetLocalTimestamp
      L8_1 = L8_1(L9_1)
      L9_1 = L6_1.OnlineTime
      L8_1 = L8_1 - L9_1
      if L7_1 < 0 and 0 < L8_1 then
        L9_1 = table
        L9_1 = L9_1.insert
        L10_1 = L1_1
        L11_1 = L6_1
        L9_1(L10_1, L11_1)
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetIsInStore]
StoreServer.SetIsInStore = function(A0_1, A1_1)
  A0_1._inStore = A1_1
end

-- Original source =?, lines 353-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetIsInStore]
StoreServer.GetIsInStore = function(A0_1)
  local L1_1
  L1_1 = A0_1._inStore
  return L1_1
end

-- Original source =?, lines 357-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetIsInWeaponSkinSale]
StoreServer.SetIsInWeaponSkinSale = function(A0_1, A1_1)
  A0_1._isInWeaponSkinSale = A1_1
end

-- Original source =?, lines 361-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetIsInWeaponSkinSale]
StoreServer.GetIsInWeaponSkinSale = function(A0_1)
  local L1_1
  L1_1 = A0_1._isInWeaponSkinSale
  return L1_1
end

-- Original source =?, lines 364-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ParseTime]
StoreServer.ParseTime = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = string
  L2_1 = L2_1.find
  L3_1 = A1_1
  L4_1 = "(%d+)-(%d+)-(%d+) (%d+):(%d+):(%d+)"
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L2_1(L3_1, L4_1)
  L10_1 = {}
  L10_1.year = L4_1
  L10_1.month = L5_1
  L10_1.day = L6_1
  L10_1.hour = L7_1
  L10_1.min = L8_1
  L10_1.sec = L9_1
  L11_1 = os
  L11_1 = L11_1.time
  L12_1 = L10_1
  return L11_1(L12_1)
end

-- Original source =?, lines 378-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:StringtoTable]
StoreServer.StringtoTable = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if A1_1 == nil then
    L2_1 = {}
    return L2_1
  end
  L2_1 = {}
  L3_1 = string
  L3_1 = L3_1.gmatch
  L4_1 = A1_1
  L5_1 = "([^,]+)"
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  for L6_1 in L3_1, L4_1, L5_1 do
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L2_1
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
  end
  return L2_1
end

-- Original source =?, lines 389-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:StringtoNumTable]
StoreServer.StringtoNumTable = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if A1_1 == nil then
    L2_1 = {}
    return L2_1
  end
  L2_1 = {}
  L3_1 = string
  L3_1 = L3_1.gmatch
  L4_1 = A1_1
  L5_1 = "([^,]+)"
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  for L6_1 in L3_1, L4_1, L5_1 do
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L2_1
    L9_1 = tonumber
    L10_1 = L6_1
    L9_1, L10_1 = L9_1(L10_1)
    L7_1(L8_1, L9_1, L10_1)
  end
  return L2_1
end

-- Original source =?, lines 400-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetMainTabTable]
StoreServer.GetMainTabTable = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = A0_1.mainTabInfos
  if L1_1 == nil then
    L1_1 = {}
    A0_1.mainTabInfos = L1_1
    L1_1 = {}
    L2_1 = pairs
    L3_1 = A0_1._StoreMainTab
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = table
      L7_1 = L7_1.insert
      L8_1 = L1_1
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
    L2_1 = table
    L2_1 = L2_1.sort
    L3_1 = L1_1
    
    function L4_1(A0_2, A1_2)
      local L2_2, L3_2
      L2_2 = A0_2.SortIndex
      L3_2 = A1_2.SortIndex
      L2_2 = L2_2 < L3_2
      return L2_2
    end
    
    L2_1(L3_1, L4_1)
    A0_1.mainTabInfos = L1_1
  end
  L1_1 = A0_1.mainTabInfos
  return L1_1
end

-- Original source =?, lines 416-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetSubTabTable]
StoreServer.GetSubTabTable = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1.subTabInfos
  if L1_1 == nil then
    L1_1 = {}
    A0_1.subTabInfos = L1_1
    L1_1 = A0_1._StoreSubTab
    L2_1 = table
    L2_1 = L2_1.sort
    L3_1 = L1_1
    
    function L4_1(A0_2, A1_2)
      local L2_2, L3_2
      L2_2 = A0_2.SortIndex
      L3_2 = A1_2.SortIndex
      L2_2 = L2_2 < L3_2
      return L2_2
    end
    
    L2_1(L3_1, L4_1)
    A0_1.subTabInfos = L1_1
    L2_1 = ipairs
    L3_1 = L1_1
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = A0_1.subTabInfos
      L8_1 = L6_1.SubTabId
      L7_1[L8_1] = L6_1
    end
  end
  L1_1 = A0_1.subTabInfos
  return L1_1
end

-- Original source =?, lines 431-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetCurrencyConfig]
StoreServer.GetCurrencyConfig = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = A0_1.currencyConfig
  if L1_1 == nil then
    L1_1 = {}
    A0_1.currencyConfig = L1_1
    L1_1 = A0_1._currencyConfig
    L2_1 = pairs
    L3_1 = L1_1
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = A0_1.currencyConfig
      L8_1 = L6_1.ItemId
      L9_1 = L6_1.CurrencyId
      L7_1[L8_1] = L9_1
      L7_1 = L6_1.ItemId
      L8_1 = ECurrencyItemId
      L8_1 = L8_1.Diamond
      if L7_1 == L8_1 then
        L7_1 = A0_1.currencyConfig
        L8_1 = L6_1.ItemId
        L9_1 = ECurrencyClientId
        L9_1 = L9_1.UnbindDiamond
        L7_1[L8_1] = L9_1
      end
    end
  end
  L1_1 = A0_1.currencyConfig
  return L1_1
end

-- Original source =?, lines 446-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:CheckIsCollaborationOn]
StoreServer.CheckIsCollaborationOn = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = nil
  A0_1.themeId = nil
  A0_1.themeTabName = nil
  A0_1.mainTabIcon = nil
  A0_1.subTabIcon = nil
  L2_1 = pairs
  L3_1 = A0_1.ThemeConfigDatas
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = Facade
    L7_1 = L7_1.ClockManager
    L8_1 = L7_1
    L7_1 = L7_1.GetLocalTimestamp
    L7_1 = L7_1(L8_1)
    L8_1 = tonumber
    L9_1 = L6_1.ThemeTabOn
    L8_1 = L8_1(L9_1)
    L7_1 = L7_1 - L8_1
    L8_1 = Facade
    L8_1 = L8_1.ClockManager
    L9_1 = L8_1
    L8_1 = L8_1.GetLocalTimestamp
    L8_1 = L8_1(L9_1)
    L9_1 = tonumber
    L10_1 = L6_1.ThemeTabOff
    L9_1 = L9_1(L10_1)
    L8_1 = L8_1 - L9_1
    if L8_1 < 0 and 0 < L7_1 then
      L1_1 = L6_1.ThemeId
      L9_1 = L6_1.ThemeId
      A0_1.themeId = L9_1
      L9_1 = L6_1.ThemeTabName
      A0_1.themeTabName = L9_1
      L9_1 = L6_1.MainTabIcon
      A0_1.mainTabIcon = L9_1
      L9_1 = L6_1.SubTabIcon
      A0_1.subTabIcon = L9_1
      break
    end
  end
  L2_1 = L1_1
  L3_1 = A0_1.themeTabName
  return L2_1, L3_1
end

-- Original source =?, lines 468-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:CheckIsLuckyNestOn]
StoreServer.CheckIsLuckyNestOn = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1.nmBeginTime
  if L1_1 ~= nil then
    L1_1 = A0_1.nmEndTime
    if L1_1 ~= nil then
      goto lbl_9
    end
  end
  L1_1 = {}
  do return L1_1 end
  ::lbl_9::
  L1_1 = {}
  L2_1 = Facade
  L2_1 = L2_1.ClockManager
  L3_1 = L2_1
  L2_1 = L2_1.GetLocalTimestamp
  L2_1 = L2_1(L3_1)
  L3_1 = tonumber
  L4_1 = A0_1.nmBeginTime
  L3_1 = L3_1(L4_1)
  L2_1 = L2_1 - L3_1
  L3_1 = Facade
  L3_1 = L3_1.ClockManager
  L4_1 = L3_1
  L3_1 = L3_1.GetLocalTimestamp
  L3_1 = L3_1(L4_1)
  L4_1 = tonumber
  L5_1 = A0_1.nmEndTime
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 - L4_1
  if L3_1 < 0 and 0 < L2_1 then
    L1_1[1] = 1
  end
  return L1_1
end

-- Original source =?, lines 481-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsHiddenBoxRemain]
StoreServer.IsHiddenBoxRemain = function(A0_1)
  local L1_1
  L1_1 = A0_1.nmTimesOfHiddenBox
  if L1_1 then
    L1_1 = A0_1.nmTimesOfHiddenBox
    if 0 < L1_1 then
      L1_1 = true
      return L1_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 488-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsNightMarketRefreshLimit]
StoreServer.IsNightMarketRefreshLimit = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.nmRefreshLimit
  if L1_1 == nil then
    L1_1 = _ENV
    L2_1 = "IsNightMarketRefreshLimit nmRefreshLimit == nil"
    L1_1(L2_1)
    L1_1 = true
    return L1_1
  end
  L1_1 = A0_1.nmEndTime
  L3_1 = A0_1
  L2_1 = A0_1.GetEggNextRefreshTime
  L2_1 = L2_1(L3_1)
  L1_1 = L1_1 - L2_1
  if L1_1 < 86395 then
    L2_1 = true
    return L2_1
  end
  L2_1 = A0_1.nmRefreshLimit
  if L2_1 then
    L2_1 = A0_1.nmRefreshLimit
    if L2_1 == 0 then
      L2_1 = true
      return L2_1
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 569-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetNMBonusItems]
StoreServer.GetNMBonusItems = function(A0_1)
  local L1_1
  L1_1 = A0_1.nmBonusItems
  return L1_1
end

-- Original source =?, lines 573-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetLuckyNestBoughtGoods]
StoreServer.SetLuckyNestBoughtGoods = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = {}
  A0_1.LuckyNestBoughtGoods = L1_1
  L1_1 = A0_1.nmBonusItems
  if L1_1 ~= nil then
    L1_1 = ipairs
    L2_1 = A0_1.nmBonusItems
    L1_1, L2_1, L3_1 = L1_1(L2_1)
    for L4_1, L5_1 in L1_1, L2_1, L3_1 do
      L6_1 = L5_1.bought
      if L6_1 then
        L6_1 = A0_1.LuckyNestBoughtGoods
        L7_1 = L5_1.prop
        L7_1 = L7_1.id
        L6_1[L7_1] = true
      end
    end
  end
  L1_1 = A0_1.nmSpecialItems
  if L1_1 ~= nil then
    L1_1 = ipairs
    L2_1 = A0_1.nmSpecialItems
    L1_1, L2_1, L3_1 = L1_1(L2_1)
    for L4_1, L5_1 in L1_1, L2_1, L3_1 do
      L6_1 = L5_1.bought
      if L6_1 then
        L6_1 = A0_1.LuckyNestBoughtGoods
        L7_1 = L5_1.prop
        L7_1 = L7_1.id
        L6_1[L7_1] = true
      end
    end
  end
  L1_1 = A0_1.nmBackItems
  if L1_1 ~= nil then
    L1_1 = ipairs
    L2_1 = A0_1.nmBackItems
    L1_1, L2_1, L3_1 = L1_1(L2_1)
    for L4_1, L5_1 in L1_1, L2_1, L3_1 do
      L6_1 = L5_1.bought
      if L6_1 then
        L6_1 = A0_1.LuckyNestBoughtGoods
        L7_1 = L5_1.prop
        L7_1 = L7_1.id
        L6_1[L7_1] = true
      end
    end
  end
  L1_1 = A0_1.Events
  L1_1 = L1_1.evtStoreBuyLuckyNestUpdate
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
end

-- Original source =?, lines 602-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetLuckyNestBoughtGoodsById]
StoreServer.SetLuckyNestBoughtGoodsById = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1.LuckyNestBoughtGoods
  L2_1[A1_1] = true
end

-- Original source =?, lines 606-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLuckyNestBoughtGoods]
StoreServer.GetLuckyNestBoughtGoods = function(A0_1)
  local L1_1
  L1_1 = A0_1.LuckyNestBoughtGoods
  return L1_1
end

-- Original source =?, lines 610-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetNMFreeBuff]
StoreServer.GetNMFreeBuff = function(A0_1)
  local L1_1
  L1_1 = A0_1.nmFreeBuff
  return L1_1
end

-- Original source =?, lines 614-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetNMEndTime]
StoreServer.GetNMEndTime = function(A0_1)
  local L1_1
  L1_1 = A0_1.nmEndTime
  return L1_1
end

-- Original source =?, lines 618-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetEggNextRefreshTime]
StoreServer.GetEggNextRefreshTime = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = TimeUtil
  L1_1 = L1_1.GetNextLocalMidnightUTCUsingClockManager
  L1_1 = L1_1()
  A0_1.nextRefreshTime = L1_1
  L1_1 = _UPVALUE1_
  L2_1 = "GetEggNextRefreshTime :"
  L3_1 = A0_1.nextRefreshTime
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.nextRefreshTime
  return L1_1
end

-- Original source =?, lines 634-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLNRewardPopBg]
StoreServer.GetLNRewardPopBg = function(A0_1)
  local L1_1
  L1_1 = A0_1._LuckyNestEventProb
  if L1_1 then
    L1_1 = A0_1._LuckyNestEventProb
    L1_1 = L1_1[1]
    if L1_1 then
      L1_1 = A0_1._LuckyNestEventProb
      L1_1 = L1_1[1]
      L1_1 = L1_1.ItemBuyBg
      return L1_1
    end
  end
end

-- Original source =?, lines 640-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetThemeId]
StoreServer.GetThemeId = function(A0_1)
  local L1_1
  L1_1 = A0_1.themeId
  return L1_1
end

-- Original source =?, lines 644-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:getCollabMainTabIcon]
StoreServer.getCollabMainTabIcon = function(A0_1)
  local L1_1
  L1_1 = A0_1.mainTabIcon
  return L1_1
end

-- Original source =?, lines 648-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:getCollabSubTabIcon]
StoreServer.getCollabSubTabIcon = function(A0_1)
  local L1_1
  L1_1 = A0_1.subTabIcon
  return L1_1
end

-- Original source =?, lines 652-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetTabMediaRowName]
StoreServer.GetTabMediaRowName = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.GetTabId
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = A0_1.mainTabTable
  if L3_1 then
    L3_1 = A0_1.mainTabTable
    L3_1 = L3_1[L2_1]
    if L3_1 then
      L3_1 = A0_1.mainTabTable
      L3_1 = L3_1[L2_1]
      L3_1 = L3_1.TabMedia
      if L3_1 then
        L3_1 = A0_1.mainTabTable
        L3_1 = L3_1[L2_1]
        L3_1 = L3_1.TabMedia
        return L3_1
      end
    end
  end
  L3_1 = ""
  return L3_1
end

-- Original source =?, lines 661-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetTabNameToTabCnt]
StoreServer.SetTabNameToTabCnt = function(A0_1, A1_1, A2_1)
  local L3_1
  if A1_1 == nil then
    return
  end
  L3_1 = A0_1.TabName2TabCnt
  L3_1[A1_1] = A2_1
end

-- Original source =?, lines 668-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetTabCnt]
StoreServer.GetTabCnt = function(A0_1, A1_1)
  local L2_1
  if A1_1 == nil then
    L2_1 = 1
    return L2_1
  end
  L2_1 = A0_1.TabName2TabCnt
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 675-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetTabNameToSubTabCnt]
StoreServer.SetTabNameToSubTabCnt = function(A0_1, A1_1, A2_1)
  local L3_1
  if A1_1 == nil then
    return
  end
  L3_1 = A0_1.TabName2SubTabCnt
  if L3_1 == nil then
    L3_1 = {}
    A0_1.TabName2SubTabCnt = L3_1
  end
  L3_1 = A0_1.TabName2SubTabCnt
  L3_1[A1_1] = A2_1
end

-- Original source =?, lines 685-693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetTabNameToSubTabCnt]
StoreServer.GetTabNameToSubTabCnt = function(A0_1, A1_1)
  local L2_1
  if A1_1 == nil then
    L2_1 = 1
    return L2_1
  end
  L2_1 = A0_1.TabName2SubTabCnt
  if L2_1 == nil then
    L2_1 = {}
    A0_1.TabName2SubTabCnt = L2_1
  end
  L2_1 = A0_1.TabName2SubTabCnt
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 695-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetTabCntToTabId]
StoreServer.SetTabCntToTabId = function(A0_1, A1_1, A2_1)
  local L3_1
  if A1_1 == nil then
    return
  end
  L3_1 = A0_1.TabCnt2TabId
  L3_1[A1_1] = A2_1
end

-- Original source =?, lines 702-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetTabId]
StoreServer.GetTabId = function(A0_1, A1_1)
  local L2_1
  if A1_1 == nil then
    L2_1 = 1
    return L2_1
  end
  L2_1 = A0_1.TabCnt2TabId
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 709-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetTabCntToTabName]
StoreServer.SetTabCntToTabName = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1
  if A1_1 == nil then
    return
  end
  L4_1 = A0_1.TabCnt2TabName
  L4_1 = L4_1[A1_1]
  if L4_1 == nil then
    L4_1 = A0_1.TabCnt2TabName
    L5_1 = {}
    L4_1[A1_1] = L5_1
  end
  L4_1 = A0_1.TabCnt2TabName
  L4_1 = L4_1[A1_1]
  L4_1[A2_1] = A3_1
end

-- Original source =?, lines 719-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetTabName]
StoreServer.GetTabName = function(A0_1, A1_1, A2_1)
  local L3_1
  if A1_1 == nil or A2_1 == nil then
    L3_1 = nil
    return L3_1
  end
  L3_1 = A0_1.TabCnt2TabName
  L3_1 = L3_1[A1_1]
  if not L3_1 then
    L3_1 = nil
    return L3_1
  end
  L3_1 = A0_1.TabCnt2TabName
  L3_1 = L3_1[A1_1]
  L3_1 = L3_1[A2_1]
  return L3_1
end

-- Original source =?, lines 731-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetJumpTab]
StoreServer.SetJumpTab = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1
  if A1_1 == nil then
    return
  end
  L4_1 = A0_1.Id2JumpPage
  L5_1 = A2_1 * 100
  L5_1 = L5_1 + A3_1
  L4_1[A1_1] = L5_1
end

-- Original source =?, lines 738-745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetJumpTab]
StoreServer.GetJumpTab = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if A1_1 ~= nil then
    L2_1 = A0_1.Id2JumpPage
    L2_1 = L2_1[A1_1]
    if L2_1 ~= nil then
      goto lbl_9
    end
  end
  L2_1 = nil
  L3_1 = nil
  do return L2_1, L3_1 end
  ::lbl_9::
  L2_1 = math
  L2_1 = L2_1.floor
  L3_1 = A0_1.Id2JumpPage
  L3_1 = L3_1[A1_1]
  L3_1 = L3_1 / 100
  L2_1 = L2_1(L3_1)
  L3_1 = A0_1.Id2JumpPage
  L3_1 = L3_1[A1_1]
  L3_1 = L3_1 % 10
  L4_1 = L2_1
  L5_1 = L3_1
  return L4_1, L5_1
end

-- Original source =?, lines 747-749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetRecommendTabId]
StoreServer.SetRecommendTabId = function(A0_1, A1_1)
  A0_1._recommendTabId = A1_1
end

-- Original source =?, lines 751-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetTabCnt2GoodsId]
StoreServer.SetTabCnt2GoodsId = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  if A1_1 == nil or A2_1 == nil or A3_1 == nil then
    return
  end
  L4_1 = _ENV
  L5_1 = "SetTabCnt2GoodsId, tabCnt1: %d, tabCnt2: %d, id: %d"
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = A0_1.TabCnt2GoodsId
  L5_1 = A1_1 * 100
  L5_1 = L5_1 + A2_1
  L4_1[L5_1] = A3_1
end

-- Original source =?, lines 759-766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetGoodsIdByTabCnt]
StoreServer.GetGoodsIdByTabCnt = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "GetGoodsIdByTabCnt, tabCnt1: %d, tabCnt2: %d"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  if A1_1 == nil or A2_1 == nil then
    L3_1 = nil
    return L3_1
  end
  L3_1 = _ENV
  L4_1 = "GetGoodsIdByTabCnt, self.TabCnt2GoodsId"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = A0_1.TabCnt2GoodsId
  L4_1 = A1_1 * 100
  L4_1 = L4_1 + A2_1
  L3_1 = L3_1[L4_1]
  return L3_1
end

-- Original source =?, lines 768-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetRecommendTabId]
StoreServer.GetRecommendTabId = function(A0_1)
  local L1_1
  L1_1 = A0_1._recommendTabId
  return L1_1
end

-- Original source =?, lines 772-802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetRelativeData]
StoreServer.GetRelativeData = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = {}
  L4_1 = EStoreTab
  L4_1 = L4_1.StaffLottery
  if A1_1 == L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1.GetDrawByType
    L6_1 = 3
    L4_1, L5_1 = L4_1(L5_1, L6_1)
    if A2_1 then
      L3_1 = L5_1
    else
      L3_1 = L4_1
    end
  else
    L4_1 = EStoreTab
    L4_1 = L4_1.HotRecommendation
    if A1_1 == L4_1 then
      L5_1 = A0_1
      L4_1 = A0_1.GetAllBundleInfo
      L4_1, L5_1 = L4_1(L5_1)
      if A2_1 then
        L3_1 = L5_1
      else
        L3_1 = L4_1
      end
    else
      L4_1 = EStoreTab
      L4_1 = L4_1.MandelLottery
      if A1_1 == L4_1 then
        L5_1 = A0_1
        L4_1 = A0_1.GetDrawByType
        L6_1 = 1
        L4_1, L5_1 = L4_1(L5_1, L6_1)
        if A2_1 then
          L3_1 = L5_1
        else
          L3_1 = L4_1
        end
      else
        L4_1 = EStoreTab
        L4_1 = L4_1.WeaponSkinSales
        if A1_1 == L4_1 then
          L5_1 = A0_1
          L4_1 = A0_1.GetMallGiftDatasInTime
          L4_1 = L4_1(L5_1)
          L3_1 = L4_1
        else
          L4_1 = EStoreTab
          L4_1 = L4_1.LuckyNest
          if A1_1 == L4_1 then
            L4_1 = Server
            L4_1 = L4_1.StoreServer
            L5_1 = L4_1
            L4_1 = L4_1.CheckIsLuckyNestOn
            L4_1 = L4_1(L5_1)
            L3_1 = L4_1
          end
        end
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 804-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetReddotChildNodes]
StoreServer.SetReddotChildNodes = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = A0_1.ReddotChildNodes
  L3_1 = L3_1[A1_1]
  if L3_1 == nil then
    L3_1 = A0_1.ReddotChildNodes
    L4_1 = {}
    L5_1 = {}
    L4_1.childNodes = L5_1
    L3_1[A1_1] = L4_1
  end
  if A2_1 ~= nil then
    L3_1 = A0_1.ReddotChildNodes
    L3_1 = L3_1[A1_1]
    L3_1 = L3_1.childNodes
    L4_1 = {}
    L3_1[A2_1] = L4_1
  end
end

-- Original source =?, lines 814-816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetReddotChildNodes]
StoreServer.GetReddotChildNodes = function(A0_1)
  local L1_1
  L1_1 = A0_1.ReddotChildNodes
  return L1_1
end

-- Original source =?, lines 818-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsReddotChildNodeExist]
StoreServer.IsReddotChildNodeExist = function(A0_1, A1_1, A2_1)
  local L3_1
  if A1_1 == nil or A2_1 == nil then
    L3_1 = false
    return L3_1
  end
  L3_1 = A0_1.ReddotChildNodes
  L3_1 = L3_1[A1_1]
  if L3_1 == nil then
    L3_1 = false
    return L3_1
  end
  if A2_1 ~= nil then
    L3_1 = A0_1.ReddotChildNodes
    L3_1 = L3_1[A1_1]
    L3_1 = L3_1.childNodes
    L3_1 = L3_1[A2_1]
    L3_1 = L3_1 ~= nil
    return L3_1
  end
end

-- Original source =?, lines 832-840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:AddStoreReddotKey]
StoreServer.AddStoreReddotKey = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = _ENV
  L4_1 = "StoreServer:AddStoreReddotKey, key, param"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.GetObserver
  L4_1 = _UPVALUE2_.EReddotTrieObserverType
  L4_1 = L4_1.Store
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.GetReddotDataNodeByKey
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 == nil then
    L5_1 = L3_1
    L4_1 = L3_1.AddReddotDataNode
    L6_1 = A1_1
    L7_1 = _UPVALUE3_.CheckStoreMidTab
    L8_1 = A2_1
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
  return A1_1
end

-- Original source =?, lines 848-862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:EnsureMandelContinuousRewardReddot]
StoreServer.EnsureMandelContinuousRewardReddot = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  if A1_1 == nil then
    L2_1 = nil
    return L2_1
  end
  L2_1 = _ENV
  L3_1 = _UPVALUE1_.tostring
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  L2_1 = L2_1 .. L3_1
  L3_1 = _UPVALUE2_.GetObserver
  L4_1 = _UPVALUE1_.EReddotTrieObserverType
  L4_1 = L4_1.Store
  L3_1 = L3_1(L4_1)
  if L3_1 == nil then
    return L2_1
  end
  L5_1 = L3_1
  L4_1 = L3_1.GetReddotDataNodeByKey
  L6_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 == nil then
    L5_1 = L3_1
    L4_1 = L3_1.AddReddotDataNode
    L6_1 = L2_1
    L7_1 = _UPVALUE3_.CheckMandelContinuousReward
    L8_1 = A1_1
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
  return L2_1
end

-- Original source =?, lines 866-878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:UpdateMandelContinuousRewardReddot]
StoreServer.UpdateMandelContinuousRewardReddot = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  if A1_1 == nil then
    return
  end
  L2_1 = GetObserver
  L3_1 = _UPVALUE1_.EReddotTrieObserverType
  L3_1 = L3_1.Store
  L2_1 = L2_1(L3_1)
  if L2_1 == nil then
    return
  end
  L3_1 = _UPVALUE2_
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A1_1
  L4_1 = L4_1(L5_1)
  L3_1 = L3_1 .. L4_1
  L5_1 = L2_1
  L4_1 = L2_1.GetReddotDataNodeByKey
  L6_1 = L3_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L5_1 = L2_1
    L4_1 = L2_1.UpdateStaticData
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 880-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:CheckAndSetThirdTabReddotByGroupID]
StoreServer.CheckAndSetThirdTabReddotByGroupID = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  if A1_1 == nil then
    return
  end
  if A1_1 ~= 1 and A1_1 ~= 3 then
    return
  end
  L4_1 = false
  L6_1 = A0_1
  L5_1 = A0_1.GetDrawByType
  L7_1 = A1_1
  L5_1, L6_1 = L5_1(L6_1, L7_1)
  L7_1 = nil
  L8_1 = nil
  if A3_1 then
    L8_1 = L6_1
  else
    L8_1 = L5_1
  end
  if L8_1 ~= nil then
    L9_1 = #L8_1
    if 0 < L9_1 then
      L9_1 = pairs
      L10_1 = L8_1
      L9_1, L10_1, L11_1 = L9_1(L10_1)
      for L12_1, L13_1 in L9_1, L10_1, L11_1 do
        L14_1 = L13_1.LotteryId
        if L14_1 == A2_1 then
          L7_1 = L13_1
        end
      end
      if L7_1 ~= nil then
        L9_1 = L7_1.RedDotKey
        if L9_1 then
          L9_1 = L7_1.RedDotKey
          if 0 < L9_1 then
            L10_1 = A0_1
            L9_1 = A0_1.GetStoreNeedShowRedDot
            L11_1 = L7_1.LotteryId
            L12_1 = L7_1.RedDotKey
            L9_1 = L9_1(L10_1, L11_1, L12_1)
            L4_1 = L9_1
          end
        end
      end
    end
  end
  if L4_1 and L7_1 ~= nil then
    L10_1 = A0_1
    L9_1 = A0_1.ReportStoreClickRedDot
    L11_1 = L7_1.LotteryId
    L12_1 = L7_1.RedDotKey
    L9_1(L10_1, L11_1, L12_1)
  end
end

-- Original source =?, lines 918-961.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreThirdTabNeedShowRedDotByGroupID]
StoreServer.GetStoreThirdTabNeedShowRedDotByGroupID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = false
  if A1_1 == nil then
    return L2_1
  end
  if 20100000 < A1_1 and A1_1 < 20300000 then
    L4_1 = A0_1
    L3_1 = A0_1.GetAllDrawByType
    L5_1 = 1
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = nil
    if L3_1 ~= nil then
      L5_1 = #L3_1
      if 0 < L5_1 then
        L5_1 = ipairs
        L6_1 = L3_1
        L5_1, L6_1, L7_1 = L5_1(L6_1)
        for L8_1, L9_1 in L5_1, L6_1, L7_1 do
          L10_1 = L9_1.LotteryId
          if A1_1 == L10_1 then
            L4_1 = L9_1
            break
          end
        end
      end
    end
    L5_1 = Server
    L5_1 = L5_1.StoreServer
    L6_1 = L5_1
    L5_1 = L5_1.GetLotteryIDByRedDotKey
    L7_1 = A1_1
    L5_1 = L5_1(L6_1, L7_1)
    if L5_1 then
      L6_1 = Server
      L6_1 = L6_1.StoreServer
      L7_1 = L6_1
      L6_1 = L6_1.IsMandelUpRewardRedDot
      L8_1 = L5_1
      L6_1 = L6_1(L7_1, L8_1)
      L2_1 = L6_1 or L2_1
      if not L6_1 then
        L6_1 = Server
        L6_1 = L6_1.StoreServer
        L7_1 = L6_1
        L6_1 = L6_1.IsMandelContinuousRewardBtnRedDotByLotteryID
        L8_1 = L5_1
        L6_1 = L6_1(L7_1, L8_1)
        L2_1 = L6_1
      end
      if L2_1 == false and L4_1 then
        L7_1 = A0_1
        L6_1 = A0_1.GetStoreNeedShowRedDot
        L8_1 = A1_1
        L9_1 = L4_1.RedDotKey
        L6_1 = L6_1(L7_1, L8_1, L9_1)
        L2_1 = L6_1
      end
    end
  elseif 20300000 < A1_1 then
    L4_1 = A0_1
    L3_1 = A0_1.GetAllDrawByType
    L5_1 = 3
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = nil
    if L3_1 ~= nil then
      L5_1 = #L3_1
      if 0 < L5_1 then
        L5_1 = ipairs
        L6_1 = L3_1
        L5_1, L6_1, L7_1 = L5_1(L6_1)
        for L8_1, L9_1 in L5_1, L6_1, L7_1 do
          L10_1 = L9_1.LotteryId
          if A1_1 == L10_1 then
            L4_1 = L9_1
            break
          end
        end
        if L4_1 ~= nil then
          L6_1 = A0_1
          L5_1 = A0_1.GetStoreNeedShowRedDot
          L7_1 = A1_1
          L8_1 = L4_1.RedDotKey
          L5_1 = L5_1(L6_1, L7_1, L8_1)
          L2_1 = L5_1
        end
      end
    end
  else
    L4_1 = A0_1
    L3_1 = A0_1.GetStoreTabNeedShowRedDotByGroupID
    L5_1 = A1_1
    L6_1 = true
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    L2_1 = L3_1
  end
  return L2_1
end

-- Original source =?, lines 963-1016.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreTabNeedShowRedDotByGroupID]
StoreServer.GetStoreTabNeedShowRedDotByGroupID = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  if A1_1 == nil then
    L3_1 = false
    return L3_1
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetMainTabTable
  L3_1(L4_1)
  L3_1 = A1_1
  if A1_1 ~= 0 then
    L4_1 = A0_1.mainTabInfos
    L4_1 = L4_1[L3_1]
    if L4_1 ~= nil then
      L4_1 = A0_1.mainTabInfos
      L4_1 = L4_1[L3_1]
      L4_1 = L4_1.SubTabList
      if L4_1 ~= nil then
        goto lbl_21
      end
    end
    L4_1 = false
    return L4_1
  end
  ::lbl_21::
  L4_1 = {}
  if A1_1 == 0 then
    L5_1 = {}
    L6_1 = "HotRecommendation"
    L5_1[1] = L6_1
    L4_1 = L5_1
  else
    L5_1 = Server
    L5_1 = L5_1.StoreServer
    L6_1 = L5_1
    L5_1 = L5_1.StringtoTable
    L7_1 = A0_1.mainTabInfos
    L7_1 = L7_1[L3_1]
    L7_1 = L7_1.SubTabList
    L5_1 = L5_1(L6_1, L7_1)
    L4_1 = L5_1
  end
  L5_1 = ipairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = false
    if A2_1 then
      L10_1 = true
    else
      L11_1 = A0_1.mainTabInfos
      L11_1 = L11_1[L3_1]
      L10_1 = L11_1.UseCollabData
    end
    L12_1 = A0_1
    L11_1 = A0_1.GetRelativeData
    L13_1 = EStoreTab
    L13_1 = L13_1[L9_1]
    L14_1 = L10_1
    L11_1 = L11_1(L12_1, L13_1, L14_1)
    L12_1 = pairs
    L13_1 = L11_1
    L12_1, L13_1, L14_1 = L12_1(L13_1)
    for L15_1, L16_1 in L12_1, L13_1, L14_1 do
      L17_1 = EStoreTab
      L17_1 = L17_1[L9_1]
      L18_1 = EStoreTab
      L18_1 = L18_1.MandelLottery
      if L17_1 == L18_1 then
        L18_1 = A0_1
        L17_1 = A0_1.IsMandelUpRewardRedDot
        L19_1 = L16_1.LotteryId
        L17_1 = L17_1(L18_1, L19_1)
        if not L17_1 then
          L17_1 = Server
          L17_1 = L17_1.StoreServer
          L18_1 = L17_1
          L17_1 = L17_1.IsMandelContinuousRewardBtnRedDotByLotteryID
          L19_1 = L16_1.LotteryId
          L17_1 = L17_1(L18_1, L19_1)
          if not L17_1 then
            goto lbl_79
          end
        end
        L17_1 = true
        do return L17_1 end
        goto lbl_122
        ::lbl_79::
        L18_1 = A0_1
        L17_1 = A0_1.GetStoreNeedShowRedDot
        L19_1 = L16_1.LotteryId
        L20_1 = L16_1.RedDotKey
        L17_1 = L17_1(L18_1, L19_1, L20_1)
        if L17_1 then
          L17_1 = true
          return L17_1
        end
      else
        L17_1 = EStoreTab
        L17_1 = L17_1[L9_1]
        L18_1 = EStoreTab
        L18_1 = L18_1.LuckyNest
        if L17_1 == L18_1 then
          L18_1 = A0_1
          L17_1 = A0_1.GetNMHasSearched
          L17_1 = L17_1(L18_1)
          if not L17_1 then
            L17_1 = true
            return L17_1
          end
        else
          L17_1 = L16_1.RedDotType
          if L17_1 == 1 then
            L17_1 = L16_1.RedDotKey
            if 0 < L17_1 then
              L17_1 = L16_1.TabId
              if L17_1 == nil then
                L17_1 = L16_1.GoodsId
              end
              if L17_1 == nil then
                L17_1 = L16_1.LotteryId
              end
              L19_1 = A0_1
              L18_1 = A0_1.GetStoreNeedShowRedDot
              L20_1 = L17_1
              L21_1 = L16_1.RedDotKey
              L18_1 = L18_1(L19_1, L20_1, L21_1)
              if L18_1 then
                L18_1 = true
                return L18_1
              end
            end
          end
        end
      end
      ::lbl_122::
    end
  end
  L5_1 = false
  return L5_1
end

-- Original source =?, lines 1018-1039.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreNeedShowRedDot]
StoreServer.GetStoreNeedShowRedDot = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  if A1_1 == nil or A2_1 == nil or A2_1 <= 0 then
    L3_1 = _ENV
    L4_1 = "StoreServer:GetStoreNeedShowRedDot, shopid or RedDotKey is nil"
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = true
  L4_1 = _UPVALUE1_.pairs
  L5_1 = A0_1.DictStoreRedDot
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    if A1_1 == L7_1 then
      L9_1 = _UPVALUE1_.pairs
      L10_1 = L8_1
      L9_1, L10_1, L11_1 = L9_1(L10_1)
      for L12_1, L13_1 in L9_1, L10_1, L11_1 do
        if L13_1 == A2_1 then
          L3_1 = false
          break
        end
      end
    end
  end
  L4_1 = _ENV
  L5_1 = "StoreServer:GetStoreNeedShowRedDot, shopid, RedDotKey, ret"
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  return L3_1
end

-- Original source =?, lines 1041-1050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetSpecialBackClientByRewardItemID]
StoreServer.GetSpecialBackClientByRewardItemID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1._StoreSpecialBackConfig
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.RewardItem
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1052-1061.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetHotRecommendationClientByTabID]
StoreServer.GetHotRecommendationClientByTabID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1._StoreHotRecommendation
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.TabId
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1063-1072.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetMallGiftClientByTabID]
StoreServer.GetMallGiftClientByTabID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1._StoreMallGiftConfig
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.GoodsId
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1074-1083.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreBHDClientByGoodsID]
StoreServer.GetStoreBHDClientByGoodsID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1._StoreBHDConfig
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.GoodsId
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1085-1097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreSeasonSpecialClientByTabID]
StoreServer.GetStoreSeasonSpecialClientByTabID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1._StoreSeasonSpecialConfig
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.TabId
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  if L2_1 == nil then
    L3_1 = _UPVALUE1_
    L4_1 = "StoreServer:GetStoreSeasonSpecialClientByTabID need config, TabId, ret"
    L5_1 = A1_1
    L6_1 = L2_1
    L3_1(L4_1, L5_1, L6_1)
  end
  return L2_1
end

-- Original source =?, lines 1099-1107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreCashAreaDiffByRegionNumericCode]
StoreServer.GetStoreCashAreaDiffByRegionNumericCode = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1._StoreCashAreaDiff
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.CountryId
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1109-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreCashAreaDiffByCurrencyCode]
StoreServer.GetStoreCashAreaDiffByCurrencyCode = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1._StoreCashAreaDiff
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.CurrencyShort
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1119-1128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryClientByTabID]
StoreServer.GetLotteryClientByTabID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1._storeLottertClientConfig
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.LotteryId
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1130-1139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryClientByMandelID]
StoreServer.GetLotteryClientByMandelID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1._storeLottertClientConfig
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.MandelItemId
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1141-1150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetThemeConfigClientByTabID]
StoreServer.GetThemeConfigClientByTabID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1._themeConfig
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.ThemeId
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1152-1162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryProbDistributionClientByID]
StoreServer.GetLotteryProbDistributionClientByID = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = nil
  L4_1 = pairs
  L5_1 = A0_1._lotteryProbDistributionClientConfig
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.LotteryId
    if A1_1 == L9_1 then
      L9_1 = L8_1.SortIndex
      if A2_1 == L9_1 then
        L3_1 = L8_1
        break
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 1164-1176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryDataByLotteryID]
StoreServer.GetLotteryDataByLotteryID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1.DictStoreLotteryItems
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.LotteryId
    if A1_1 == L8_1 then
      L9_1 = A0_1
      L8_1 = A0_1.CheckLotteryInTime
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 == true then
        L2_1 = L7_1
        L8_1 = _UPVALUE1_
        L9_1 = "[StoreServer] GetLotteryDataByLotteryID get data:"
        L10_1 = L7_1.LotteryId
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1178-1187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryDatas]
StoreServer.GetLotteryDatas = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1.DictStoreLotteryItems
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L8_1 = A0_1
    L7_1 = A0_1.CheckLotteryInTime
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 == true then
      L7_1 = table
      L7_1 = L7_1.insert
      L8_1 = L1_1
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
  end
  return L1_1
end

-- Original source =?, lines 1189-1200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetMallGiftDatas]
StoreServer.GetMallGiftDatas = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1.DictStoreMallGiftItems
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.IsBlocked
    if L7_1 ~= nil then
      L7_1 = L6_1.IsBlocked
      if not (L7_1 < 1) then
        goto lbl_20
      end
    end
    L7_1 = L6_1.UpType
    if L7_1 ~= 2 then
      L7_1 = table
      L7_1 = L7_1.insert
      L8_1 = L1_1
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
    ::lbl_20::
  end
  return L1_1
end

-- Original source =?, lines 1202-1214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetMallGiftDatasInTime]
StoreServer.GetMallGiftDatasInTime = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = A0_1
  L1_1 = A0_1.GetMallGiftDatas
  L1_1 = L1_1(L2_1)
  L2_1 = {}
  L3_1 = pairs
  L4_1 = L1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = Facade
    L8_1 = L8_1.ClockManager
    L9_1 = L8_1
    L8_1 = L8_1.GetLocalTimestamp
    L8_1 = L8_1(L9_1)
    L9_1 = L7_1.OfflineTime
    L8_1 = L8_1 - L9_1
    L9_1 = Facade
    L9_1 = L9_1.ClockManager
    L10_1 = L9_1
    L9_1 = L9_1.GetLocalTimestamp
    L9_1 = L9_1(L10_1)
    L10_1 = L7_1.OnlineTime
    L9_1 = L9_1 - L10_1
    if L8_1 < 0 and 0 < L9_1 then
      L10_1 = table
      L10_1 = L10_1.insert
      L11_1 = L2_1
      L12_1 = L7_1
      L10_1(L11_1, L12_1)
    end
  end
  return L2_1
end

-- Original source =?, lines 1216-1223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreBHDDatas]
StoreServer.GetStoreBHDDatas = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1.DictStoreBHDItems
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L1_1
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
  end
  return L1_1
end

-- Original source =?, lines 1225-1234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetMallGiftWeaponSkins]
StoreServer.GetMallGiftWeaponSkins = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1.DictStoreMallGiftItems
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.GoodsType
    if L7_1 == 0 then
      L7_1 = table
      L7_1 = L7_1.insert
      L8_1 = L1_1
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
  end
  return L1_1
end

-- Original source =?, lines 1236-1245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetMallGiftDataByGoodsID]
StoreServer.GetMallGiftDataByGoodsID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1.DictStoreMallGiftItems
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.GoodsId
    if A1_1 == L8_1 then
      L2_1 = L7_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1247-1256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetMallGiftWeaponSkinDataByItemID]
StoreServer.GetMallGiftWeaponSkinDataByItemID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1.DictStoreMallGiftItems
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.GoodsType
    if L8_1 == 0 then
      L8_1 = L7_1.BundleItems
      L8_1 = #L8_1
      if 0 < L8_1 then
        L8_1 = L7_1.BundleItems
        L8_1 = L8_1[1]
        L8_1 = L8_1.id
        if L8_1 == A1_1 then
          L2_1 = L7_1
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1259-1290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendHeroDrawData]
StoreServer.SendHeroDrawData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = A0_1._isAlreadyRequested
  if L1_1 then
    return
  end
  L1_1 = A0_1._heroPropList
  if L1_1 == nil then
    L1_1 = {}
    A0_1._heroPropList = L1_1
  end

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = ipairs
      L2_2 = A0_2.lottery_pool_info
      if not L2_2 then
        L2_2 = {}
      end
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = ipairs
        L7_2 = L5_2.lottery_rewards
        if not L7_2 then
          L7_2 = {}
        end
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = pairs
          L12_2 = L10_2.props
          if not L12_2 then
            L12_2 = {}
          end
          L11_2, L12_2, L13_2 = L11_2(L12_2)
          for L14_2, L15_2 in L11_2, L12_2, L13_2 do
            if L15_2 then
              L16_2 = L15_2.id
              if L16_2 then
                L16_2 = A0_1._heroPropList
                L17_2 = L15_2.id
                L16_2[L17_2] = true
                A0_1._isAlreadyRequested = true
              end
            end
          end
        end
      end
    end
  end

  L2_1 = ipairs
  L3_1 = A0_1.lottery_item_descs
  if not L3_1 then
    L3_1 = {}
  end
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 then
      L7_1 = L6_1.lottery_type
      if L7_1 == 3 then
        L7_1 = L6_1.lottery_id
        if L7_1 then
          L7_1 = L6_1.lottery_id
          if L7_1 ~= 0 then
            L7_1 = pb
            L7_1 = L7_1.CSShopGetLotteryInfoReq
            L8_1 = L7_1
            L7_1 = L7_1.New
            L7_1 = L7_1(L8_1)
            L8_1 = L6_1.lottery_id
            L7_1.lottery_id = L8_1
            L9_1 = L7_1
            L8_1 = L7_1.Request
            L10_1 = L1_1
            L8_1(L9_1, L10_1)
          end
        end
      end
    end
  end
end

-- Original source =?, lines 1293-1306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendMandelDrawData]
StoreServer.SendMandelDrawData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = A0_1
  L1_1 = A0_1.GetDrawByType
  L3_1 = 1
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = {}
  L3_1 = CreateCallBack

  function L4_1()
    local L0_2, L1_2
    L0_2 = A0_1.Events
    L0_2 = L0_2.evtStoreMandelDrawDataUpdated
    L1_2 = L0_2
    L0_2 = L0_2.Invoke
    L0_2(L1_2)
  end

  L5_1 = A0_1
  L3_1 = L3_1(L4_1, L5_1)
  if L1_1 then
    L4_1 = pairs
    L5_1 = L1_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = table
      L9_1 = L9_1.insert
      L10_1 = L2_1
      L11_1 = L8_1.MandelItemId
      L9_1(L10_1, L11_1)
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetStoreBoxInfosByItemIDs
  L6_1 = L2_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 1309-1316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendBoxData]
StoreServer.SendBoxData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = pairs
  L2_1 = A0_1.DictStoreLotteryItems
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = L5_1.MandelItemId
    if L6_1 and 0 < L6_1 then
      L8_1 = A0_1
      L7_1 = A0_1.GetStoreBoxItem
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
  end
end

-- Original source =?, lines 1319-1356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:CheckStorePropExist]
StoreServer.CheckStorePropExist = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  if A1_1 == nil then
    L2_1 = false
    return L2_1
  end
  L2_1 = ipairs
  L3_1 = A0_1.lottery_item_descs
  if not L3_1 then
    L3_1 = {}
  end
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 then
      L7_1 = L6_1.lottery_id
      L8_1 = tonumber
      L9_1 = A1_1
      L8_1 = L8_1(L9_1)
      if L7_1 == L8_1 then
        L7_1 = true
        return L7_1
      end
    end
  end
  L2_1 = ipairs
  L3_1 = A0_1.mall_gift_descs
  if not L3_1 then
    L3_1 = {}
  end
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 then
      L7_1 = L6_1.goods_id
      L8_1 = tonumber
      L9_1 = A1_1
      L8_1 = L8_1(L9_1)
      if L7_1 == L8_1 then
        L7_1 = true
        return L7_1
      end
    end
  end
  L2_1 = ipairs
  L3_1 = A0_1.hot_recommendation_descs
  if not L3_1 then
    L3_1 = {}
  end
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 then
      L7_1 = L6_1.tab_id
      L8_1 = tonumber
      L9_1 = A1_1
      L8_1 = L8_1(L9_1)
      if L7_1 == L8_1 then
        L7_1 = true
        return L7_1
      end
    end
  end
  L2_1 = pairs
  L3_1 = A0_1.DictStoreMallGiftItems
  if not L3_1 then
    L3_1 = {}
  end
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 then
      L7_1 = L6_1.IsBlocked
      if L7_1 ~= 1 then
        L7_1 = ipairs
        L8_1 = L6_1.BundleItems
        if not L8_1 then
          L8_1 = {}
        end
        L7_1, L8_1, L9_1 = L7_1(L8_1)
        for L10_1, L11_1 in L7_1, L8_1, L9_1 do
          if L11_1 then
            L12_1 = L11_1.id
            L13_1 = tonumber
            L14_1 = A1_1
            L13_1 = L13_1(L14_1)
            if L12_1 == L13_1 then
              L12_1 = true
              return L12_1
            end
          end
        end
      end
    end
  end
  L2_1 = A0_1._heroPropList
  if L2_1 then
    L2_1 = A0_1._heroPropList
    L3_1 = tonumber
    L4_1 = A1_1
    L3_1 = L3_1(L4_1)
    L2_1 = L2_1[L3_1]
    if L2_1 then
      L2_1 = true
      return L2_1
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 1358-1389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetDrawByType]
StoreServer.GetDrawByType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = Server
  L2_1 = L2_1.SDKInfoServer
  L3_1 = L2_1
  L2_1 = L2_1.GetShouldBlockBrazilLootBox
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = {}
    L3_1 = {}
    return L2_1, L3_1
  end
  L2_1 = {}
  L3_1 = {}
  L4_1 = pairs
  L5_1 = A0_1.DictStoreLotteryItems
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.LotteryType
    if A1_1 == L9_1 then
      L10_1 = A0_1
      L9_1 = A0_1.CheckLotteryInTime
      L11_1 = L8_1
      L9_1 = L9_1(L10_1, L11_1)
      if L9_1 == true then
        L9_1 = L8_1.IsCollaboration
        L10_1 = A0_1.themeId
        if L9_1 ~= L10_1 then
          L9_1 = table
          L9_1 = L9_1.insert
          L10_1 = L2_1
          L11_1 = L8_1
          L9_1(L10_1, L11_1)
          L9_1 = _UPVALUE1_
          L10_1 = "[StoreServer] GetDrawByType get data:"
          L11_1 = L8_1.LotteryId
          L10_1 = L10_1 .. L11_1
          L9_1(L10_1)
        else
          L9_1 = table
          L9_1 = L9_1.insert
          L10_1 = L3_1
          L11_1 = L8_1
          L9_1(L10_1, L11_1)
        end
      end
    end
  end
  L4_1 = table
  L4_1 = L4_1.sort
  L5_1 = L2_1

  function L6_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.SortIndex
    L3_2 = A1_2.SortIndex
    L2_2 = L2_2 < L3_2
    return L2_2
  end

  L4_1(L5_1, L6_1)
  L4_1 = table
  L4_1 = L4_1.sort
  L5_1 = L3_1

  function L6_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.SortIndex
    L3_2 = A1_2.SortIndex
    L2_2 = L2_2 < L3_2
    return L2_2
  end

  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_
  L5_1 = "[StoreServer] GetDrawByType get data  ret count, res count:"
  L6_1 = #L2_1
  L7_1 = " "
  L8_1 = #L3_1
  L5_1 = L5_1 .. L6_1 .. L7_1 .. L8_1
  L4_1(L5_1)
  L4_1 = L2_1
  L5_1 = L3_1
  return L4_1, L5_1
end

-- Original source =?, lines 1391-1407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetAllDrawByType]
StoreServer.GetAllDrawByType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A0_1.DictStoreLotteryItems
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.LotteryType
    if A1_1 == L8_1 then
      L9_1 = A0_1
      L8_1 = A0_1.CheckLotteryInTime
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 == true then
        L8_1 = table
        L8_1 = L8_1.insert
        L9_1 = L2_1
        L10_1 = L7_1
        L8_1(L9_1, L10_1)
        L8_1 = _UPVALUE1_
        L9_1 = "[StoreServer] GetDrawByType get data:"
        L10_1 = L7_1.LotteryId
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  L3_1 = table
  L3_1 = L3_1.sort
  L4_1 = L2_1

  function L5_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.SortIndex
    L3_2 = A1_2.SortIndex
    L2_2 = L2_2 < L3_2
    return L2_2
  end

  L3_1(L4_1, L5_1)
  return L2_1
end

-- Original source =?, lines 1409-1431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetDrawByLotteryID]
StoreServer.GetDrawByLotteryID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1.DictStoreLotteryItems
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.LotteryId
    if A1_1 == L8_1 then
      L9_1 = A0_1
      L8_1 = A0_1.CheckLotteryInTime
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 == true then
        L2_1 = L7_1
        L8_1 = _UPVALUE1_
        L9_1 = "[StoreServer] GetDrawByLotteryID get data:"
        L10_1 = L7_1.LotteryId
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  if L2_1 == nil then
    L4_1 = A0_1
    L3_1 = A0_1.GetLotteryClientByTabID
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 ~= nil then
      L4_1 = _UPVALUE2_
      L5_1 = L4_1
      L4_1 = L4_1.New
      L6_1 = nil
      L7_1 = L3_1
      L4_1 = L4_1(L5_1, L6_1, L7_1)
      L2_1 = L4_1
      L4_1 = L3_1.MandelItemId
      L2_1.MandelItemId = L4_1
      L4_1 = L3_1.LotteryId
      L2_1.LotteryId = L4_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1433-1455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetDrawByMandelID]
StoreServer.GetDrawByMandelID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1.DictStoreLotteryItems
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.MandelItemId
    if A1_1 == L8_1 then
      L9_1 = A0_1
      L8_1 = A0_1.CheckLotteryInTime
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 == true then
        L2_1 = L7_1
        L8_1 = _UPVALUE1_
        L9_1 = "[StoreServer][GetDrawByMandelID] GetDrawByLotteryID get data:"
        L10_1 = L7_1.MandelItemId
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  if L2_1 == nil then
    L4_1 = A0_1
    L3_1 = A0_1.GetLotteryClientByMandelID
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 ~= nil then
      L4_1 = _UPVALUE2_
      L5_1 = L4_1
      L4_1 = L4_1.New
      L6_1 = nil
      L7_1 = L3_1
      L4_1 = L4_1(L5_1, L6_1, L7_1)
      L2_1 = L4_1
      L4_1 = L3_1.MandelItemId
      L2_1.MandelItemId = L4_1
      L4_1 = L3_1.LotteryId
      L2_1.LotteryId = L4_1
      L4_1 = L3_1.LotteryKeyId
      L2_1.LotteryKeyId = L4_1
    end
  end
  return L2_1
end

-- Original source =?, lines 1457-1468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:CheckMallGiftInTime]
StoreServer.CheckMallGiftInTime = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = false
  if A1_1 ~= nil then
    L3_1 = Facade
    L3_1 = L3_1.ClockManager
    L4_1 = L3_1
    L3_1 = L3_1.GetLocalTimestamp
    L3_1 = L3_1(L4_1)
    L4_1 = A1_1.GoodsType
    if L4_1 == 1 then
      L4_1 = A1_1.OnlineTime
      if L3_1 > L4_1 then
        L4_1 = A1_1.OfflineTime
        if L3_1 < L4_1 then
          L2_1 = true
        end
      end
    end
  end
  L3_1 = _UPVALUE1_
  L4_1 = "[StoreServer:CheckMallGiftInTime] GoodsId:"
  L5_1 = A1_1.GoodsId
  L6_1 = ", isIntime:"
  L7_1 = tostring
  L8_1 = L2_1
  L7_1 = L7_1(L8_1)
  L4_1 = L4_1 .. L5_1 .. L6_1 .. L7_1
  L3_1(L4_1)
  return L2_1
end

-- Original source =?, lines 1470-1480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:CheckLotteryInTime]
StoreServer.CheckLotteryInTime = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = false
  if A1_1 ~= nil then
    L3_1 = Facade
    L3_1 = L3_1.ClockManager
    L4_1 = L3_1
    L3_1 = L3_1.GetLocalTimestamp
    L3_1 = L3_1(L4_1)
    L4_1 = A1_1.BeginTime
    if L3_1 > L4_1 then
      L4_1 = A1_1.EndTime
      if L3_1 < L4_1 then
        L2_1 = true
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1482-1491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryBoxConfigByID]
StoreServer.GetLotteryBoxConfigByID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = pairs
  L3_1 = A0_1._lotteryBoxConfig
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.BoxID
    if A1_1 == L7_1 then
      L7_1 = _UPVALUE1_
      L8_1 = "[StoreServer] GetLotteryBoxConfigByID get data:"
      L9_1 = L6_1.BoxID
      L8_1 = L8_1 .. L9_1
      L7_1(L8_1)
      return L6_1
    end
  end
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 1493-1503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryBoxGroupConfigByID]
StoreServer.GetLotteryBoxGroupConfigByID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A0_1._lotteryBoxGroupConfig
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.BoxID
    if A1_1 == L8_1 then
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = L2_1
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
      L8_1 = _UPVALUE1_
      L9_1 = "[StoreServer] GetLotteryBoxGroupConfigByID get data:"
      L10_1 = L7_1.BoxID
      L9_1 = L9_1 .. L10_1
      L8_1(L9_1)
    end
  end
  return L2_1
end

-- Original source =?, lines 1505-1517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetFreeMandelBrickConfigByID]
StoreServer.GetFreeMandelBrickConfigByID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1._FreeMandelBrickConfig
  if not L2_1 then
    L2_1 = nil
    return L2_1
  end
  L2_1 = pairs
  L3_1 = A0_1._FreeMandelBrickConfig
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.FreeMandelBrickID
    if A1_1 == L7_1 then
      return L6_1
    end
  end
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 1519-1532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetCurrSeasonMandelID]
StoreServer.GetCurrSeasonMandelID = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = A0_1._FreeMandelBrickConfig
  if not L1_1 then
    L1_1 = nil
    return L1_1
  end
  L1_1 = Server
  L1_1 = L1_1.BattlePassServer
  L2_1 = L1_1
  L1_1 = L1_1.GetSeasonID
  L1_1 = L1_1(L2_1)
  L2_1 = pairs
  L3_1 = A0_1._FreeMandelBrickConfig
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.SeasonID
    if L1_1 == L7_1 then
      L7_1 = L6_1.FreeMandelBrickID
      return L7_1
    end
  end
  L2_1 = 16110001002
  return L2_1
end

-- Original source =?, lines 1534-1546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetSeasonByMandelID]
StoreServer.GetSeasonByMandelID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1._FreeMandelBrickConfig
  if not L2_1 then
    L2_1 = nil
    return L2_1
  end
  L2_1 = pairs
  L3_1 = A0_1._FreeMandelBrickConfig
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.FreeMandelBrickID
    if L7_1 == A1_1 then
      L7_1 = L6_1.SeasonID
      return L7_1
    end
  end
  L2_1 = 202501
  return L2_1
end

-- Original source =?, lines 1548-1558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryBoxPropConfigByID]
StoreServer.GetLotteryBoxPropConfigByID = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = pairs
  L4_1 = A0_1._lotteryBoxPropConfig
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.GroupID
    if A1_1 == L8_1 then
      L8_1 = {}
      L9_1 = L7_1.GroupID
      L8_1.GroupID = L9_1
      L9_1 = L7_1.PropID
      L8_1.PropID = L9_1
      L9_1 = table
      L9_1 = L9_1.insert
      L10_1 = A2_1
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
    end
  end
end

-- Original source =?, lines 1560-1566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryBoxPropSingleConfigByID]
StoreServer.GetLotteryBoxPropSingleConfigByID = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = pairs
  L4_1 = A0_1._lotteryBoxPropConfig
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.GroupID
    if A1_1 == L8_1 then
      L8_1 = L7_1.PropID
      if A2_1 == L8_1 then
        return L7_1
      end
    end
  end
end

-- Original source =?, lines 1568-1581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetRecommondBuyRecordByTabId]
StoreServer.GetRecommondBuyRecordByTabId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = nil
  L3_1 = A0_1.hot_recommendation_records
  if L3_1 ~= nil then
    L3_1 = pairs
    L4_1 = A0_1.hot_recommendation_records
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1.tab_id
      if A1_1 == L8_1 then
        L2_1 = L7_1
        L8_1 = _UPVALUE1_
        L9_1 = "[StoreServer] GetRecommondBuyRecordByTabId get data:"
        L10_1 = A1_1
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1585-1594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetBuyLimitResetTimeByLimitType]
StoreServer.GetBuyLimitResetTimeByLimitType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = 0
  L3_1 = pairs
  L4_1 = A0_1.limit_list
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.limit_type
    if A1_1 == L8_1 then
      L2_1 = L7_1.start_time
    end
  end
  return L2_1
end

-- Original source =?, lines 1597-1610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetSpecialItemInfoByPresentItemId]
StoreServer.GetSpecialItemInfoByPresentItemId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = A0_1.special_item_list
  if not L3_1 then
    return L2_1
  end
  L3_1 = pairs
  L4_1 = A0_1.special_item_list
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.present_item_id
    if A1_1 == L8_1 then
      L2_1 = L7_1
      break
    end
  end
  return L2_1
end

-- Original source =?, lines 1613-1626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetGetMallGiftRecordByGoodsId]
StoreServer.GetGetMallGiftRecordByGoodsId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = nil
  L3_1 = A0_1.mall_gift_records
  if L3_1 ~= nil then
    L3_1 = pairs
    L4_1 = A0_1.mall_gift_records
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1.goods_id
      if A1_1 == L8_1 then
        L2_1 = L7_1
        L8_1 = _UPVALUE1_
        L9_1 = "[StoreServer] GetGetMallGiftRecordByGoodsId get data:"
        L10_1 = A1_1
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1628-1639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetGetSeasonSpecial]
StoreServer.GetGetSeasonSpecial = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = nil
  L3_1 = pairs
  L4_1 = A0_1.DictStoreHotRecommendItems
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.TabId
    if A1_1 == L8_1 then
      L8_1 = L7_1.IsSeasonSpecial
      if L8_1 == 1 then
        L9_1 = A0_1
        L8_1 = A0_1.GetGetSeasonSpecialNeedShow
        L10_1 = L7_1.TabId
        L8_1 = L8_1(L9_1, L10_1)
        if L8_1 == true then
          L2_1 = L7_1
          break
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1641-1666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetGetSeasonSpecialNeedShow]
StoreServer.GetGetSeasonSpecialNeedShow = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = false
  L3_1 = _ENV
  L4_1 = "[StoreServer] GetGetSeasonSpecialNeedShow TabId:"
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = A0_1.season_special_id
  if L3_1 ~= nil then
    L3_1 = _UPVALUE1_.pairs
    L4_1 = A0_1.season_special_id
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      if A1_1 == L7_1 then
        L2_1 = true
        L8_1 = _ENV
        L9_1 = "needshow"
        L8_1(L9_1)
        break
      end
    end
  end
  L3_1 = A0_1.mall_gift_records
  if L3_1 ~= nil then
    L3_1 = _UPVALUE1_.pairs
    L4_1 = A0_1.mall_gift_records
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1.goods_id
      if A1_1 == L8_1 then
        L2_1 = false
        L8_1 = _ENV
        L9_1 = "[StoreServer] GetGetSeasonSpeacialNeedShow has buyed:"
        L10_1 = A1_1
        L8_1(L9_1, L10_1)
        break
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1668-1681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetGetMallBHDRecordByGoodsId]
StoreServer.GetGetMallBHDRecordByGoodsId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = false
  L3_1 = A0_1.bhd_list
  if L3_1 ~= nil then
    L3_1 = pairs
    L4_1 = A0_1.bhd_list
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      if A1_1 == L7_1 then
        L2_1 = true
        L8_1 = _UPVALUE1_
        L9_1 = "[StoreServer] GetGetMallBHDRecordByGoodsId get data:"
        L10_1 = A1_1
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1684-1697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryRecordsByLotteryId]
StoreServer.GetLotteryRecordsByLotteryId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = {}
  L3_1 = A0_1.lottery_records
  if L3_1 ~= nil then
    L3_1 = pairs
    L4_1 = A0_1.lottery_records
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      if A1_1 == L6_1 then
        L2_1 = L7_1
        L8_1 = _UPVALUE1_
        L9_1 = "[StoreServer] GetLotteryRecordsByLotteryId get data:"
        L10_1 = A1_1
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1699-1712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotterySpecialItemBuyConfig]
StoreServer.GetLotterySpecialItemBuyConfig = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = nil
  L3_1 = A0_1._SpecialItemBuyConfig
  if L3_1 ~= nil then
    L3_1 = pairs
    L4_1 = A0_1._SpecialItemBuyConfig
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1.PresentItemID
      if A1_1 == L8_1 then
        L2_1 = L7_1
        L8_1 = _UPVALUE1_
        L9_1 = "[StoreServer] GetLotterySpecialItemBuyConfig get data:"
        L10_1 = A1_1
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1715-1728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotterySpecialItemBuyConfigByPresentItemId]
StoreServer.GetLotterySpecialItemBuyConfigByPresentItemId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = nil
  L3_1 = A0_1._SpecialItemBuyConfig
  if L3_1 ~= nil then
    L3_1 = pairs
    L4_1 = A0_1._SpecialItemBuyConfig
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1.PresentItemID
      if A1_1 == L8_1 then
        L2_1 = L7_1
        L8_1 = _UPVALUE1_
        L9_1 = "[StoreServer] GetLotterySpecialItemBuyConfigByPresentItemId get data:"
        L10_1 = A1_1
        L9_1 = L9_1 .. L10_1
        L8_1(L9_1)
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1730-1802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:BuyLotteryItem]
StoreServer.BuyLotteryItem = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1)
  local L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L8_1 = setdefault
  L9_1 = A6_1
  L10_1 = true
  L8_1 = L8_1(L9_1, L10_1)
  A6_1 = L8_1

  function L8_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = {}
      L2_2 = _UPVALUE0_
      if L2_2 then
        L2_2 = ipairs
        L3_2 = _UPVALUE0_
        L2_2, L3_2, L4_2 = L2_2(L3_2)
        for L5_2, L6_2 in L2_2, L3_2, L4_2 do
          L1_2[L6_2] = true
        end
      end
      L2_2 = ipairs
      L3_2 = A0_2.change
      L3_2 = L3_2.prop_changes
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = L6_2.prop
        L7_2 = L7_2.id
        L7_2 = L1_2[L7_2]
        if L7_2 then
          L7_2 = L6_2.prop
          L7_2.bGiveaway = true
        end
      end
      L2_2 = _UPVALUE2_
      if L2_2 then
        L2_2 = _UPVALUE2_
        L3_2 = A0_2
        L2_2(L3_2)
      else
        L2_2 = A0_1.Events
        L2_2 = L2_2.evtStoreMandelLotteryItemBuyChange
        L3_2 = L2_2
        L2_2 = L2_2.Invoke
        L4_2 = A0_2.change
        L2_2(L3_2, L4_2)
      end
    else
      L1_2 = _UPVALUE4_
      L2_2 = "[StoreServer] BuyLotteryItem res.result:"
      L3_2 = tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreMandelLotteryItemBuyFailed
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
    end
  end

  if A6_1 then
    L9_1 = pb
    L9_1 = L9_1.CSShopBuyLotteryItemReq
    L10_1 = L9_1
    L9_1 = L9_1.New
    L9_1 = L9_1(L10_1)
    L10_1 = A1_1[1]
    L10_1 = L10_1.price
    L11_1 = A1_1[1]
    L11_1 = L11_1.price_substitute
    L10_1 = L10_1 + L11_1
    L12_1 = A0_1
    L11_1 = A0_1.GetToPayMoney
    L13_1 = A1_1[1]
    L13_1 = L13_1.currency_type
    L14_1 = A1_1[1]
    L14_1 = L14_1.currency_type_substitute
    L15_1 = L10_1
    L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1)
    if 0 < L11_1 then
      L12_1 = {}
      L13_1 = {}
      L15_1 = A0_1
      L14_1 = A0_1.GetTimeLimitComsumeCouponId
      L14_1 = L14_1(L15_1)
      L13_1.currency_type = L14_1
      L13_1.price = L11_1
      L12_1[1] = L13_1
      L13_1 = A1_1[1]
      L13_1.replace_tickets = L12_1
    end
    L9_1.buy_props = A1_1
    L9_1.is_open_directly = A2_1
    L9_1.lottery_id = A3_1
    if A5_1 ~= nil then
      L9_1.lottery_round = A5_1
    end
    L13_1 = L9_1
    L12_1 = L9_1.Request
    L14_1 = L8_1
    L12_1(L13_1, L14_1)
  else
    L9_1 = pb
    L9_1 = L9_1.CSShopOpenLotteryItemReq
    L10_1 = L9_1
    L9_1 = L9_1.New
    L9_1 = L9_1(L10_1)
    L9_1.lottery_id = A3_1
    L10_1 = A1_1[1]
    L10_1 = L10_1.price
    L11_1 = A1_1[1]
    L11_1 = L11_1.price_substitute
    L10_1 = L10_1 + L11_1
    L12_1 = A0_1
    L11_1 = A0_1.GetToPayMoney
    L13_1 = A1_1[1]
    L13_1 = L13_1.currency_type
    L14_1 = A1_1[1]
    L14_1 = L14_1.currency_type_substitute
    L15_1 = L10_1
    L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1)
    if 0 < L11_1 then
      L12_1 = {}
      L13_1 = {}
      L15_1 = A0_1
      L14_1 = A0_1.GetTimeLimitComsumeCouponId
      L14_1 = L14_1(L15_1)
      L13_1.currency_type = L14_1
      L13_1.price = L11_1
      L12_1[1] = L13_1
      L13_1 = A1_1[1]
      L13_1.replace_tickets = L12_1
    end
    L12_1 = A1_1[1]
    L9_1.buy_prop = L12_1
    L9_1.round = A5_1
    L13_1 = L9_1
    L12_1 = L9_1.Request
    L14_1 = L8_1
    L15_1 = {}
    L15_1.bShowErrTip = true
    L12_1(L13_1, L14_1, L15_1)
  end
end

-- Original source =?, lines 1805-1844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OpenMandelBox]
StoreServer.OpenMandelBox = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.send_by_mail
      if L1_2 == true then
        L1_2 = LuaGlobalEvents
        L1_2 = L1_2.evtServerShowTip
        L2_2 = L1_2
        L1_2 = L1_2.Invoke
        L3_2 = ServerTipCode
        L3_2 = L3_2.RewardInventoryIsFull
        L1_2(L2_2, L3_2)
      end
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreOpenBoxSuccess
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.change
      L1_2(L2_2, L3_2)
    else
      L1_2 = _UPVALUE2_
      L2_2 = "[StoreServer] OpenMandelBox res.result:"
      L3_2 = tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L5_1 = pb
  L5_1 = L5_1.CSOpenBoxReq
  L6_1 = L5_1
  L5_1 = L5_1.New
  L5_1 = L5_1(L6_1)
  L6_1 = {}
  L5_1.box_list = L6_1
  L6_1 = ipairs
  L7_1 = A1_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = 0
    L12_1 = _UPVALUE2_.GetItemConfigById
    L13_1 = L10_1.id
    L12_1 = L12_1(L13_1)
    if L12_1 then
      L13_1 = L12_1.ConnectedPool
      L11_1 = L13_1 or L11_1
      if not L13_1 then
        L11_1 = 0
      end
    end
    L13_1 = pb
    L13_1 = L13_1.LotteryBoxData
    L14_1 = L13_1
    L13_1 = L13_1.New
    L13_1 = L13_1(L14_1)
    L13_1.box_id = L11_1
    L13_1.num = A2_1
    L14_1 = L10_1.id
    L13_1.opened_prop_id = L14_1
    L14_1 = L10_1.gid
    L13_1.opened_prop_gid = L14_1
    L14_1 = L10_1.num
    L13_1.opened_prop_num = L14_1
    L14_1 = table
    L14_1 = L14_1.insert
    L15_1 = L5_1.box_list
    L16_1 = L13_1
    L14_1(L15_1, L16_1)
    L15_1 = A0_1
    L14_1 = A0_1.ClearBoxInfoCache
    L16_1 = L11_1
    L14_1(L15_1, L16_1)
    L14_1 = _UPVALUE1_
    L15_1 = "[StoreServer] OpenMandelBox item.id:"
    L16_1 = L10_1.id
    L15_1 = L15_1 .. L16_1
    L14_1(L15_1)
  end
  L5_1.instant_assemble = A3_1
  L7_1 = L5_1
  L6_1 = L5_1.Request
  L8_1 = L4_1
  L6_1(L7_1, L8_1)
end

-- Original source =?, lines 1846-1898.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OpenAlphaCardBox]
StoreServer.OpenAlphaCardBox = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = {}
      L2_2 = {}
      L3_2 = pairs
      L4_2 = A0_2.change
      L4_2 = L4_2.prop_changes
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.change_type
        L9_2 = PropChangeType
        L9_2 = L9_2.SendBuyMail
        if L8_2 == L9_2 then
          L8_2 = LuaGlobalEvents
          L8_2 = L8_2.evtServerShowTip
          L9_2 = L8_2
          L8_2 = L8_2.Invoke
          L10_2 = ServerTipCode
          L10_2 = L10_2.RewardInventoryIsFull
          return L8_2(L9_2, L10_2)
        end
        L8_2 = L7_2.change_type
        L9_2 = PropChangeType
        L9_2 = L9_2.Add
        if L8_2 ~= L9_2 then
          L8_2 = L7_2.change_type
          L9_2 = PropChangeType
          L9_2 = L9_2.Modify
          if L8_2 ~= L9_2 then
            goto lbl_48
          end
        end
        L8_2 = L7_2.prop
        L8_2 = L8_2.num
        if 0 <= L8_2 then
          L8_2 = _UPVALUE1_.CreateItemByPropInfo
          L9_2 = L7_2.prop
          L10_2 = L7_2
          L8_2 = L8_2(L9_2, L10_2)
          if L8_2 then
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L1_2
            L11_2 = L8_2
            L9_2(L10_2, L11_2)
          end
        end
        ::lbl_48::
      end
      L3_2 = #L1_2
      if L3_2 == 0 then
        L3_2 = _UPVALUE2_
        L4_2 = "[RewardServer][OpenBlindBox]OnBlindBoxOpenRes： itemlist is empty"
        L3_2(L4_2)
      end
      L3_2 = Module
      L3_2 = L3_2.Store
      L3_2 = L3_2.Field
      L4_2 = L3_2
      L3_2 = L3_2.SetAlphaCardOpenSubUI
      L5_2 = true
      L3_2(L4_2, L5_2)
      L3_2 = A0_1
      L4_2 = L3_2
      L3_2 = L3_2.ProcessRewardItems
      L5_2 = L1_2
      L6_2 = A0_2.prop_list
      L3_2(L4_2, L5_2, L6_2)
    else
      L1_2 = A0_2.result
      if L1_2 then
        L1_2 = A0_2.result
        if L1_2 == -1 then
          L1_2 = LuaGlobalEvents
          L1_2 = L1_2.evtServerShowTip
          L2_2 = L1_2
          L1_2 = L1_2.Invoke
          L3_2 = ServerTipCode
          L3_2 = L3_2.RewardOpenBlindBoxTimeout
          L1_2(L2_2, L3_2)
      end
      else
        L1_2 = _UPVALUE4_
        L2_2 = "[StoreServer] OpenAlphaCardBox res.result:"
        L3_2 = tostring
        L4_2 = A0_2.result
        L3_2 = L3_2(L4_2)
        L2_2 = L2_2 .. L3_2
        L1_2(L2_2)
      end
    end
  end

  L5_1 = pb
  L5_1 = L5_1.CSOpenBoxReq
  L6_1 = L5_1
  L5_1 = L5_1.New
  L5_1 = L5_1(L6_1)
  L6_1 = {}
  L5_1.box_list = L6_1
  L6_1 = A3_1
  L7_1 = pb
  L7_1 = L7_1.LotteryBoxData
  L8_1 = L7_1
  L7_1 = L7_1.New
  L7_1 = L7_1(L8_1)
  L7_1.box_id = L6_1
  L7_1.num = A2_1
  L7_1.opened_prop_id = A1_1
  L7_1.opened_prop_gid = 0
  L7_1.opened_prop_num = A2_1
  L8_1 = table
  L8_1 = L8_1.insert
  L9_1 = L5_1.box_list
  L10_1 = L7_1
  L8_1(L9_1, L10_1)
  L9_1 = A0_1
  L8_1 = A0_1.ClearBoxInfoCache
  L10_1 = L6_1
  L8_1(L9_1, L10_1)
  L8_1 = _UPVALUE3_
  L9_1 = "[StoreServer] OpenAlphaCardBox item.id:"
  L10_1 = A1_1
  L9_1 = L9_1 .. L10_1
  L8_1(L9_1)
  L9_1 = L5_1
  L8_1 = L5_1.Request
  L10_1 = L4_1
  L8_1(L9_1, L10_1)
end

-- Original source =?, lines 1900-2010.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ProcessRewardItems]
StoreServer.ProcessRewardItems = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
  L3_1 = 0
  L4_1 = {}
  L5_1 = {}
  L7_1 = A0_1
  L6_1 = A0_1.BuildAlphaCardFillerMap
  L8_1 = A2_1
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = ipairs
  L8_1 = A1_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = _UPVALUE1_.GetItemQuality
    L13_1 = L11_1.id
    L12_1 = L12_1(L13_1)
    if L3_1 < L12_1 then
      L3_1 = L12_1
    end
    L11_1.quality = L12_1
    L13_1 = false
    L14_1 = 0
    L15_1 = nil
    L16_1 = L6_1.__hasPropList
    if L16_1 == true then
      L17_1 = A0_1
      L16_1 = A0_1.PopAlphaCardFillerGroup
      L18_1 = L6_1
      L19_1 = L11_1.id
      L20_1 = L11_1.num
      L16_1 = L16_1(L17_1, L18_1, L19_1, L20_1)
      L15_1 = L16_1
      L13_1 = L15_1 ~= nil
    else
      L17_1 = A0_1
      L16_1 = A0_1.IsAlphaCardFilter
      L18_1 = L11_1.num
      L19_1 = L11_1.id
      L16_1, L17_1 = L16_1(L17_1, L18_1, L19_1)
      L14_1 = L17_1
      L13_1 = L16_1
    end
    if L13_1 == true then
      if L15_1 ~= nil then
        L17_1 = A0_1
        L16_1 = A0_1.GetAlphaCardGroupIndexByGroupId
        L18_1 = L15_1
        L16_1 = L16_1(L17_1, L18_1)
        if L16_1 ~= nil then
          L14_1 = L16_1
        end
      end
      if L14_1 == nil or L14_1 == 0 then
        L17_1 = A0_1
        L16_1 = A0_1.IsAlphaCardFilter
        L18_1 = L11_1.num
        L19_1 = L11_1.id
        L16_1, L17_1 = L16_1(L17_1, L18_1, L19_1)
        L14_1 = L17_1
      end
      L17_1 = A0_1
      L16_1 = A0_1.GetAlphaCardRandomPropId
      L18_1 = L14_1
      L16_1 = L16_1(L17_1, L18_1)
      if L16_1 ~= nil then
        L11_1.src_id = L16_1
        L17_1 = _UPVALUE1_.GetItemQuality
        L18_1 = L16_1
        L17_1 = L17_1(L18_1)
        if L3_1 < L17_1 then
          L3_1 = L17_1
        end
      end
    end
    L17_1 = A0_1
    L16_1 = A0_1.IsBundleItem
    L18_1 = L11_1.id
    L16_1, L17_1 = L16_1(L17_1, L18_1)
    if L16_1 == true and L17_1 then
      L18_1 = true
      L19_1 = ipairs
      L20_1 = L4_1
      L19_1, L20_1, L21_1 = L19_1(L20_1)
      for L22_1, L23_1 in L19_1, L20_1, L21_1 do
        L24_1 = L23_1.TabId
        L25_1 = L17_1.TabId
        if L24_1 == L25_1 then
          L18_1 = false
        end
      end
      if L18_1 then
        L19_1 = table
        L19_1 = L19_1.insert
        L20_1 = L4_1
        L21_1 = L17_1
        L19_1(L20_1, L21_1)
      end
    else
      L18_1 = table
      L18_1 = L18_1.insert
      L19_1 = L5_1
      L20_1 = L11_1
      L18_1(L19_1, L20_1)
    end
  end
  L8_1 = A0_1
  L7_1 = A0_1.SortRecommendList
  L9_1 = L4_1
  L7_1 = L7_1(L8_1, L9_1)
  L4_1 = L7_1
  L7_1 = {}
  L8_1 = ipairs
  L9_1 = L4_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = L12_1.BundleItems
    if L13_1 then
      L13_1 = L12_1.BundleItems
      L13_1 = #L13_1
      if 0 < L13_1 then
        L13_1 = ipairs
        L14_1 = L12_1.BundleItems
        L13_1, L14_1, L15_1 = L13_1(L14_1)
        for L16_1, L17_1 in L13_1, L14_1, L15_1 do
          L19_1 = A0_1
          L18_1 = A0_1.GetAlphaCardSoundList
          L20_1 = L17_1
          L18_1 = L18_1(L19_1, L20_1)
          if L18_1 then
            L19_1 = ipairs
            L20_1 = L18_1
            L19_1, L20_1, L21_1 = L19_1(L20_1)
            for L22_1, L23_1 in L19_1, L20_1, L21_1 do
              L24_1 = ItemBase
              L25_1 = L24_1
              L24_1 = L24_1.NewIns
              L26_1 = L23_1
              L27_1 = 1
              L28_1 = 0
              L24_1 = L24_1(L25_1, L26_1, L27_1, L28_1)
              L25_1 = table
              L25_1 = L25_1.insert
              L26_1 = L7_1
              L27_1 = L24_1
              L25_1(L26_1, L27_1)
            end
          else
            L19_1 = ItemBase
            L20_1 = L19_1
            L19_1 = L19_1.NewIns
            L21_1 = L17_1
            L22_1 = 1
            L23_1 = 0
            L19_1 = L19_1(L20_1, L21_1, L22_1, L23_1)
            L20_1 = table
            L20_1 = L20_1.insert
            L21_1 = L7_1
            L22_1 = L19_1
            L20_1(L21_1, L22_1)
          end
        end
      end
    end
  end
  L8_1 = #L7_1
  L9_1 = 1
  L10_1 = -1
  for L11_1 = L8_1, L9_1, L10_1 do
    L12_1 = L7_1[L11_1]
    L12_1 = L12_1.itemMainType
    L13_1 = EItemType
    L13_1 = L13_1.HeroAccessory
    if L12_1 == L13_1 then
      L12_1 = L7_1[L11_1]
      L12_1 = L12_1.itemSubType
      L13_1 = EHeroAccessroy
      L13_1 = L13_1.Lines
      if L12_1 == L13_1 then
        goto lbl_192
      end
      L12_1 = L7_1[L11_1]
      L12_1 = L12_1.itemSubType
      L13_1 = EHeroAccessroy
      L13_1 = L13_1.KillaLines
      if L12_1 == L13_1 then
        goto lbl_192
      end
    end
    L12_1 = table
    L12_1 = L12_1.insert
    L13_1 = L5_1
    L14_1 = 1
    L15_1 = L7_1[L11_1]
    L12_1(L13_1, L14_1, L15_1)
    ::lbl_192::
  end
  L8_1 = table
  L8_1 = L8_1.sort
  L9_1 = L5_1

  function L10_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.quality
    L3_2 = A1_2.quality
    L2_2 = L2_2 > L3_2
    return L2_2
  end

  L8_1(L9_1, L10_1)

  function L8_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L0_2 = Facade
    L0_2 = L0_2.UIManager
    L1_2 = L0_2
    L0_2 = L0_2.CommitTransition
    L2_2 = true
    L0_2(L1_2, L2_2)
    L0_2 = Server
    L0_2 = L0_2.RewardServer
    L0_2 = L0_2.Events
    L0_2 = L0_2.evtCloseRewardSceneView
    L1_2 = L0_2
    L0_2 = L0_2.Invoke
    L0_2(L1_2)
    L0_2 = ServerTipCode
    L0_2 = L0_2.GetItemTitle
    L1_2 = Module
    L1_2 = L1_2.Reward
    L2_2 = L1_2
    L1_2 = L1_2.OpenSpecialRewardPanel
    L3_2 = _UPVALUE1_
    L1_2(L2_2, L3_2)
    L1_2 = Module
    L1_2 = L1_2.Reward
    L2_2 = L1_2
    L1_2 = L1_2.OpenRewardPanel
    L3_2 = Module
    L3_2 = L3_2.Store
    L3_2 = L3_2.Config
    L3_2 = L3_2.Loc
    L3_2 = L3_2.GetItemWindow
    L4_2 = nil
    L5_2 = _UPVALUE2_
    L6_2 = nil
    L7_2 = false
    L8_2 = false
    L9_2 = false
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L1_2 = Server
    L1_2 = L1_2.RewardServer
    L1_2 = L1_2.Events
    L1_2 = L1_2.evtOnDrawShowFinished
    L2_2 = L1_2
    L1_2 = L1_2.Invoke
    L1_2(L2_2)
  end

  L9_1 = Server
  L9_1 = L9_1.RewardServer
  L9_1 = L9_1.Events
  L9_1 = L9_1.evtOpenAlphaCardRewardSceneView
  L10_1 = L9_1
  L9_1 = L9_1.Invoke
  L11_1 = L8_1
  L12_1 = L3_1
  L9_1(L10_1, L11_1, L12_1)
end

-- Original source =?, lines 2012-2057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SortRecommendList]
StoreServer.SortRecommendList = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L7_1.TabId = L6_1
    L8_1 = table
    L8_1 = L8_1.insert
    L9_1 = L2_1
    L10_1 = L7_1
    L8_1(L9_1, L10_1)
  end
  L3_1 = table
  L3_1 = L3_1.sort
  L4_1 = L2_1

  function L5_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
    L2_2 = false
    L3_2 = false
    if not L2_2 then
      L4_2 = A0_2.BundleItems
      if L4_2 then
        L4_2 = A0_2.BundleItems
        L4_2 = #L4_2
        if 0 < L4_2 then
          L4_2 = false
          L5_2 = ipairs
          L6_2 = A0_2.BundleItems
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L10_2 = Server
            L10_2 = L10_2.StoreServer
            L11_2 = L10_2
            L10_2 = L10_2.IsHaved
            L12_2 = L9_2
            L10_2 = L10_2(L11_2, L12_2)
            if L10_2 then
              L4_2 = true
              break
            end
          end
          L2_2 = L4_2
        end
      end
    end
    if not L3_2 then
      L4_2 = A1_2.BundleItems
      if L4_2 then
        L4_2 = A1_2.BundleItems
        L4_2 = #L4_2
        if 0 < L4_2 then
          L4_2 = false
          L5_2 = ipairs
          L6_2 = A1_2.BundleItems
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L10_2 = Server
            L10_2 = L10_2.StoreServer
            L11_2 = L10_2
            L10_2 = L10_2.IsHaved
            L12_2 = L9_2
            L10_2 = L10_2(L11_2, L12_2)
            if L10_2 then
              L4_2 = true
              break
            end
          end
          L3_2 = L4_2
        end
      end
    end
    if L2_2 == L3_2 then
      L4_2 = A0_2.SortIndex
      L5_2 = A1_2.SortIndex
      L4_2 = L4_2 < L5_2
      return L4_2
    elseif L2_2 then
      L4_2 = false
      return L4_2
    else
      L4_2 = true
      return L4_2
    end
  end

  L3_1(L4_1, L5_1)
  return L2_1
end

-- Original source =?, lines 2059-2075.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetTimeLimitComsumeCouponId]
StoreServer.GetTimeLimitComsumeCouponId = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = A0_1.timeLimitComsumeCouponId
  if L1_1 == nil then
    L1_1 = nil
    L2_1 = ipairs
    L3_1 = A0_1._PropCombinationConfig
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = L6_1.CombinationID
      if L7_1 == 1 then
        L1_1 = L6_1.PropArray
      end
    end
    L2_1 = {}
    L3_1 = string
    L3_1 = L3_1.gmatch
    L4_1 = L1_1
    L5_1 = "%d+"
    L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
    for L6_1 in L3_1, L4_1, L5_1 do
      L7_1 = table
      L7_1 = L7_1.insert
      L8_1 = L2_1
      L9_1 = tonumber
      L10_1 = L6_1
      L9_1, L10_1 = L9_1(L10_1)
      L7_1(L8_1, L9_1, L10_1)
    end
    L3_1 = L2_1[1]
    A0_1.timeLimitComsumeCouponId = L3_1
  end
  L1_1 = _UPVALUE1_
  L2_1 = "[StoreServer] GetTimeLimitComsumeCouponId:"
  L3_1 = A0_1.timeLimitComsumeCouponId
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.timeLimitComsumeCouponId
  return L1_1
end

-- Original source =?, lines 2077-2096.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:RefreshServerThemeItemInfo]
StoreServer.RefreshServerThemeItemInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = A0_1
  L1_1 = A0_1.CheckIsCollaborationOn
  L1_1(L2_1)
  L1_1 = pairs
  L2_1 = A0_1.ThemeBundleList
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = A0_1.DictStoreHotRecommendItems
    L7_1 = L5_1.id
    L6_1 = L6_1[L7_1]
    if L6_1 then
      L6_1 = A0_1.DictStoreHotRecommendItems
      L7_1 = L5_1.id
      L6_1 = L6_1[L7_1]
      L7_1 = L6_1
      L6_1 = L6_1.RefreshServerThemeInfo
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
    end
  end
  L1_1 = pairs
  L2_1 = A0_1.ThemeTabList
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = A0_1.ThemeConfigDatas
    L7_1 = L5_1.id
    L6_1 = L6_1[L7_1]
    if L6_1 then
      L6_1 = A0_1.ThemeConfigDatas
      L7_1 = L5_1.id
      L6_1 = L6_1[L7_1]
      L7_1 = L6_1
      L6_1 = L6_1.RefreshServerInfo
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
    else
      L7_1 = A0_1
      L6_1 = A0_1.GetThemeConfigClientByTabID
      L8_1 = L5_1.id
      L6_1 = L6_1(L7_1, L8_1)
      if L6_1 ~= nil then
        L7_1 = A0_1.ThemeConfigDatas
        L8_1 = L5_1.id
        L9_1 = _UPVALUE1_
        L10_1 = L9_1
        L9_1 = L9_1.New
        L11_1 = L5_1
        L12_1 = L6_1
        L9_1 = L9_1(L10_1, L11_1, L12_1)
        L7_1[L8_1] = L9_1
      end
    end
  end
end

-- Original source =?, lines 2098-2209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:RefreshServerItemInfo]
StoreServer.RefreshServerItemInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1.hot_recommendation_descs
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = A0_1.DictStoreHotRecommendItems
    L8_1 = L6_1.tab_id
    L7_1 = L7_1[L8_1]
    if L7_1 then
      L7_1 = A0_1.DictStoreHotRecommendItems
      L8_1 = L6_1.tab_id
      L7_1 = L7_1[L8_1]
      L8_1 = L7_1
      L7_1 = L7_1.RefreshServerInfo
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    else
      L8_1 = A0_1
      L7_1 = A0_1.GetHotRecommendationClientByTabID
      L9_1 = L6_1.tab_id
      L7_1 = L7_1(L8_1, L9_1)
      if L7_1 ~= nil then
        L8_1 = A0_1.DictStoreHotRecommendItems
        L9_1 = L6_1.tab_id
        L10_1 = _UPVALUE1_
        L11_1 = L10_1
        L10_1 = L10_1.New
        L12_1 = L6_1
        L13_1 = L7_1
        L10_1 = L10_1(L11_1, L12_1, L13_1)
        L8_1[L9_1] = L10_1
      end
    end
  end
  L2_1 = pairs
  L3_1 = A0_1.mall_gift_descs
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.up_type
    if L7_1 ~= 3 then
      L7_1 = L6_1.is_season_special
      if L7_1 == 1 then
        L7_1 = table
        L7_1 = L7_1.insert
        L8_1 = L1_1
        L9_1 = L6_1.goods_id
        L7_1(L8_1, L9_1)
        L7_1 = A0_1.DictStoreHotRecommendItems
        L8_1 = L6_1.goods_id
        L7_1 = L7_1[L8_1]
        if L7_1 then
          L7_1 = A0_1.DictStoreHotRecommendItems
          L8_1 = L6_1.goods_id
          L7_1 = L7_1[L8_1]
          L8_1 = L7_1
          L7_1 = L7_1.RefreshServerInfo
          L9_1 = L6_1
          L7_1(L8_1, L9_1)
        else
          L8_1 = A0_1
          L7_1 = A0_1.GetStoreSeasonSpecialClientByTabID
          L9_1 = L6_1.goods_id
          L7_1 = L7_1(L8_1, L9_1)
          if L7_1 ~= nil then
            L8_1 = A0_1.DictStoreHotRecommendItems
            L9_1 = L6_1.goods_id
            L10_1 = _UPVALUE2_
            L11_1 = L10_1
            L10_1 = L10_1.New
            L12_1 = L6_1
            L13_1 = L7_1
            L10_1 = L10_1(L11_1, L12_1, L13_1)
            L8_1[L9_1] = L10_1
          end
        end
        L7_1 = A0_1.season_pack_offline_st
        if L7_1 then
          L7_1 = A0_1.DictStoreHotRecommendItems
          L8_1 = L6_1.goods_id
          L7_1 = L7_1[L8_1]
          if L7_1 then
            L7_1 = A0_1.DictStoreHotRecommendItems
            L8_1 = L6_1.goods_id
            L7_1 = L7_1[L8_1]
            L8_1 = A0_1.season_pack_offline_st
            L7_1.OfflineTime = L8_1
          end
        end
      else
        L7_1 = A0_1.DictStoreMallGiftItems
        L8_1 = L6_1.goods_id
        L7_1 = L7_1[L8_1]
        if L7_1 then
          L7_1 = A0_1.DictStoreMallGiftItems
          L8_1 = L6_1.goods_id
          L7_1 = L7_1[L8_1]
          L8_1 = L7_1
          L7_1 = L7_1.RefreshServerInfo
          L9_1 = L6_1
          L7_1(L8_1, L9_1)
        else
          L8_1 = A0_1
          L7_1 = A0_1.GetMallGiftClientByTabID
          L9_1 = L6_1.goods_id
          L7_1 = L7_1(L8_1, L9_1)
          if L7_1 ~= nil then
            L8_1 = A0_1.DictStoreMallGiftItems
            L9_1 = L6_1.goods_id
            L10_1 = _UPVALUE2_
            L11_1 = L10_1
            L10_1 = L10_1.New
            L12_1 = L6_1
            L13_1 = L7_1
            L10_1 = L10_1(L11_1, L12_1, L13_1)
            L8_1[L9_1] = L10_1
          end
        end
      end
    end
  end
  L2_1 = pairs
  L3_1 = A0_1.lottery_item_descs
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = A0_1.DictStoreLotteryItems
    L8_1 = L6_1.lottery_id
    L7_1 = L7_1[L8_1]
    if L7_1 then
      L7_1 = A0_1.DictStoreLotteryItems
      L8_1 = L6_1.lottery_id
      L7_1 = L7_1[L8_1]
      L8_1 = L7_1
      L7_1 = L7_1.RefreshServerInfo
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    else
      L8_1 = A0_1
      L7_1 = A0_1.GetLotteryClientByTabID
      L9_1 = L6_1.lottery_id
      L7_1 = L7_1(L8_1, L9_1)
      if L7_1 ~= nil then
        L8_1 = A0_1.DictStoreLotteryItems
        L9_1 = L6_1.lottery_id
        L10_1 = _UPVALUE3_
        L11_1 = L10_1
        L10_1 = L10_1.New
        L12_1 = L6_1
        L13_1 = L7_1
        L10_1 = L10_1(L11_1, L12_1, L13_1)
        L8_1[L9_1] = L10_1
        L8_1 = IsPS5Family
        L8_1 = L8_1()
        if L8_1 then
          L8_1 = "PaperSprite'/Game/UI/UIAtlas/System/Store/BakedSprite/Store_Icon_11.Store_Icon_11'"
          L9_1 = A0_1.DictStoreLotteryItems
          L10_1 = L6_1.lottery_id
          L9_1 = L9_1[L10_1]
          L9_1 = L9_1.LotteryIcon
          if L9_1 == L8_1 then
            L9_1 = A0_1.DictStoreLotteryItems
            L10_1 = L6_1.lottery_id
            L9_1 = L9_1[L10_1]
            L9_1.LotteryIcon = "PaperSprite'/Game/UI_HD/UIAtlas/Common_Console/BakedSprite/Icon_Controller.Icon_Controller'"
          end
        end
      end
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetDrawByType
  L4_1 = 3
  L2_1, L3_1 = L2_1(L3_1, L4_1)
  L4_1 = #L3_1
  if not (0 < L4_1) then
    L4_1 = #L2_1
    if not (0 < L4_1) then
      goto lbl_190
    end
  end
  L4_1 = L3_1[1]
  if L4_1 then
    L4_1 = L3_1[1]
    L4_1 = L4_1.IsCollaboration
    L5_1 = A0_1.themeId
    if L4_1 == L5_1 then
      L4_1 = L3_1[1]
      L4_1 = L4_1.LotteryId
      A0_1.currentLotteryId = L4_1
  end
  else
    L4_1 = L2_1[1]
    L4_1 = L4_1.LotteryId
    A0_1.currentLotteryId = L4_1
  end
  L4_1 = A0_1.currentLotteryId
  if L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1.GetServerLotteryInfo
    L6_1 = A0_1.currentLotteryId
    L4_1(L5_1, L6_1)
  end
  ::lbl_190::
  L5_1 = A0_1
  L4_1 = A0_1.RefreshLotteryRedDotKey2LotteryID
  L4_1(L5_1)
  L4_1 = A0_1.needRefreshInfoFirstTime
  if L4_1 == true then
    A0_1.needRefreshInfoFirstTime = false
    L4_1 = IsMobile
    L4_1 = L4_1()
    if L4_1 then
      L4_1 = IsBuildRegionGA
      L4_1 = L4_1()
      if L4_1 then
    end
    else
      L4_1 = Server
      L4_1 = L4_1.StoreServer
      L5_1 = L4_1
      L4_1 = L4_1.GetAllStoreProductInfo
      L6_1 = L1_1
      L4_1 = L4_1(L5_1, L6_1)
      if L4_1 ~= nil then
        L5_1 = _UPVALUE4_
        L6_1 = "StoreMainPanel:OnOpen Module.Pay:GetProductInfo count:"
        L7_1 = #L4_1
        L6_1 = L6_1 .. L7_1
        L5_1(L6_1)
        L5_1 = Module
        L5_1 = L5_1.Pay
        L6_1 = L5_1
        L5_1 = L5_1.GetProductInfo
        L7_1 = L4_1
        L5_1(L6_1, L7_1)
      end
    end
    L5_1 = A0_1
    L4_1 = A0_1.PreDownloadRecommendCDN
    L4_1(L5_1)
  end
end

-- Original source =?, lines 2211-2297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:PreDownloadRecommendCDN]
StoreServer.PreDownloadRecommendCDN = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    return
  end
  L1_1 = {}
  L2_1 = Server
  L2_1 = L2_1.StoreServer
  L3_1 = L2_1
  L2_1 = L2_1.GetHotRecommendationDatas
  L2_1 = L2_1(L3_1)
  L1_1 = L2_1
  L2_1 = table
  L2_1 = L2_1.sort
  L3_1 = L1_1

  function L4_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
    L2_2 = false
    L3_2 = false
    L4_2 = Server
    L4_2 = L4_2.StoreServer
    L5_2 = L4_2
    L4_2 = L4_2.GetRecommondBuyRecordByTabId
    L6_2 = A0_2.TabId
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = Server
    L5_2 = L5_2.StoreServer
    L6_2 = L5_2
    L5_2 = L5_2.GetRecommondBuyRecordByTabId
    L7_2 = A1_2.TabId
    L5_2 = L5_2(L6_2, L7_2)
    L2_2 = L4_2 ~= nil
    L3_2 = L5_2 ~= nil
    if not L2_2 then
      L6_2 = A0_2.BundleItems
      if L6_2 then
        L6_2 = A0_2.BundleItems
        L6_2 = #L6_2
        if 0 < L6_2 then
          L6_2 = true
          L7_2 = ipairs
          L8_2 = A0_2.BundleItems
          L7_2, L8_2, L9_2 = L7_2(L8_2)
          for L10_2, L11_2 in L7_2, L8_2, L9_2 do
            L12_2 = Server
            L12_2 = L12_2.StoreServer
            L13_2 = L12_2
            L12_2 = L12_2.IsHaved
            L14_2 = L11_2.id
            L12_2 = L12_2(L13_2, L14_2)
            if not L12_2 then
              L6_2 = false
            end
          end
          L2_2 = L6_2
        end
      end
    end
    if not L3_2 then
      L6_2 = A1_2.BundleItems
      if L6_2 then
        L6_2 = A1_2.BundleItems
        L6_2 = #L6_2
        if 0 < L6_2 then
          L6_2 = true
          L7_2 = ipairs
          L8_2 = A1_2.BundleItems
          L7_2, L8_2, L9_2 = L7_2(L8_2)
          for L10_2, L11_2 in L7_2, L8_2, L9_2 do
            L12_2 = Server
            L12_2 = L12_2.StoreServer
            L13_2 = L12_2
            L12_2 = L12_2.IsHaved
            L14_2 = L11_2.id
            L12_2 = L12_2(L13_2, L14_2)
            if not L12_2 then
              L6_2 = false
            end
          end
          L3_2 = L6_2
        end
      end
    end
    if L2_2 == L3_2 then
      L6_2 = A0_2.SortIndex
      L7_2 = A1_2.SortIndex
      L6_2 = L6_2 < L7_2
      return L6_2
    elseif L2_2 then
      L6_2 = false
      return L6_2
    else
      L6_2 = true
      return L6_2
    end
  end

  L2_1(L3_1, L4_1)
  L2_1 = 0
  L3_1 = 1
  L4_1 = #L1_1
  L5_1 = 1
  for L6_1 = L3_1, L4_1, L5_1 do
    L7_1 = L1_1[L6_1]
    L8_1 = false
    L9_1 = L7_1.ImageSourceSmall_CDN_Mobile
    if L9_1 then
      L9_1 = L7_1.ImageSourceSmall_CDN_Mobile
      if L9_1 ~= "" then
        L9_1 = Module
        L9_1 = L9_1.CDNIcon
        L10_1 = L9_1
        L9_1 = L9_1.ReqCdnDownload
        L11_1 = L7_1.ImageSourceSmall_CDN_Mobile
        L9_1(L10_1, L11_1)
        L8_1 = true
      end
    end
    L9_1 = L7_1.ImageSourceBig_CDN_Mobile
    if L9_1 then
      L9_1 = L7_1.ImageSourceBig_CDN_Mobile
      if L9_1 ~= "" then
        L9_1 = Module
        L9_1 = L9_1.CDNIcon
        L10_1 = L9_1
        L9_1 = L9_1.ReqCdnDownload
        L11_1 = L7_1.ImageSourceBig_CDN_Mobile
        L9_1(L10_1, L11_1)
        L8_1 = true
      end
    end
    L9_1 = _UPVALUE1_.IsSimpleChineseEnv
    L9_1 = L9_1()
    if L9_1 then
      L9_1 = L7_1.ImageSourceLogo_CDN_CN_Mobile
      if L9_1 then
        L9_1 = L7_1.ImageSourceLogo_CDN_CN_Mobile
        if L9_1 ~= "" then
          L9_1 = Module
          L9_1 = L9_1.CDNIcon
          L10_1 = L9_1
          L9_1 = L9_1.ReqCdnDownload
          L11_1 = L7_1.ImageSourceLogo_CDN_CN_Mobile
          L9_1(L10_1, L11_1)
          L8_1 = true
        end
      end
    else
      L9_1 = L7_1.ImageSourceLogo_CDN_EN_Mobile
      if L9_1 then
        L9_1 = L7_1.ImageSourceLogo_CDN_EN_Mobile
        if L9_1 ~= "" then
          L9_1 = Module
          L9_1 = L9_1.CDNIcon
          L10_1 = L9_1
          L9_1 = L9_1.ReqCdnDownload
          L11_1 = L7_1.ImageSourceLogo_CDN_EN_Mobile
          L9_1(L10_1, L11_1)
          L8_1 = true
        end
      end
    end
    L9_1 = L7_1.WbpImagePath_CDN
    if L9_1 then
      L9_1 = L7_1.WbpImagePath_CDN
      if L9_1 ~= "" then
        L9_1 = Module
        L9_1 = L9_1.CDNIcon
        L10_1 = L9_1
        L9_1 = L9_1.ReqCdnDownload
        L11_1 = L7_1.WbpImagePath_CDN
        L9_1(L10_1, L11_1)
        L8_1 = true
      end
    end
    if L8_1 then
      L2_1 = L2_1 + 1
    end
    if L2_1 == 6 then
      break
    end
  end
end

-- Original source =?, lines 2299-2308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:RefreshSeasonSpecial]
StoreServer.RefreshSeasonSpecial = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = pairs
  L2_1 = A0_1.season_special_id
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = A0_1.DictStoreHotRecommendItems
    L6_1 = L6_1[L5_1]
    if L6_1 then
      L6_1 = A0_1.DictStoreHotRecommendItems
      L6_1 = L6_1[L5_1]
      L7_1 = A0_1.season_pack_offline_st
      L6_1.OfflineTime = L7_1
      L7_1 = A0_1
      L6_1 = A0_1.GetMallGiftBuyPriceAndPriceOringin
      L8_1 = A0_1.DictStoreHotRecommendItems
      L8_1 = L8_1[L5_1]
      L6_1, L7_1 = L6_1(L7_1, L8_1)
      L8_1 = A0_1.DictStoreHotRecommendItems
      L8_1 = L8_1[L5_1]
      L8_1.DisBundlePrice = L6_1
      L8_1 = A0_1.DictStoreHotRecommendItems
      L8_1 = L8_1[L5_1]
      L8_1.BundlePrice = L7_1
    end
  end
end

-- Original source =?, lines 2310-2339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopGetThemeBundleTimeConfigReq]
StoreServer.SendShopGetThemeBundleTimeConfigReq = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnShopGetThemeBundleTimeConfigRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE2_
      if L1_2 then
        L1_2 = A0_1.ThemeTabList
        L1_2 = #L1_2
        L2_2 = A0_2.theme_tab_list
        L2_2 = #L2_2
        if L1_2 == L2_2 then
          L1_2 = A0_1.ThemeBundleList
          L1_2 = #L1_2
          L2_2 = A0_2.bundle_list
          L2_2 = #L2_2
          if L1_2 == L2_2 then
            goto lbl_30
          end
        end
        A0_1._isDataChanged = true
        L1_2 = _ENV
        L2_2 = "[StoreServer] fOnShopGetThemeBundleTimeConfigRes first self._isDataChanged = true"
        L1_2(L2_2)
      end
      ::lbl_30::
      L1_2 = A0_2.theme_tab_list
      A0_1.ThemeTabList = L1_2
      L1_2 = A0_2.bundle_list
      A0_1.ThemeBundleList = L1_2
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.RefreshServerThemeItemInfo
      L1_2(L2_2)
    else
      L1_2 = _UPVALUE4_
      L2_2 = "[StoreServer] fOnShopGetThemeBundleTimeConfigRes res.result:"
      L3_2 = _UPVALUE1_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE2_
    if L1_2 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.AddRefreshCount
      L1_2(L2_2)
    end
  end

  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSShopGetThemeBundleTimeConfigReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 2341-2404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopNewGetConfigReq]
StoreServer.SendShopNewGetConfigReq = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnShopNewGetConfigRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE2_
      if L1_2 then
        L1_2 = A0_1.hot_recommendation_descs
        L1_2 = #L1_2
        L2_2 = A0_2.hot_recommendation_descs
        L2_2 = #L2_2
        if L1_2 == L2_2 then
          L1_2 = A0_1.mall_gift_descs
          L1_2 = #L1_2
          L2_2 = A0_2.mall_gift_descs
          L2_2 = #L2_2
          if L1_2 == L2_2 then
            L1_2 = A0_1.lottery_item_descs
            L1_2 = #L1_2
            L2_2 = A0_2.lottery_item_descs
            L2_2 = #L2_2
            if L1_2 == L2_2 then
              goto lbl_36
            end
          end
        end
        A0_1._isDataChanged = true
        L1_2 = _ENV
        L2_2 = "[StoreServer] fOnShopNewGetConfigRes first self._isDataChanged = true"
        L1_2(L2_2)
      end
      ::lbl_36::
      L1_2 = A0_2.hot_recommendation_descs
      A0_1.hot_recommendation_descs = L1_2
      L1_2 = A0_2.mall_gift_descs
      A0_1.mall_gift_descs = L1_2
      L1_2 = A0_2.lottery_item_descs
      A0_1.lottery_item_descs = L1_2
      L1_2 = A0_2.limit_list
      A0_1.limit_list = L1_2
      L1_2 = A0_2.special_item_list
      A0_1.special_item_list = L1_2
      L1_2 = A0_2.has_cur_special_back
      A0_1.has_cur_special_back = L1_2
      L1_2 = A0_2.next_special_back_refresh_time
      A0_1.next_special_back_refresh_time = L1_2
      L1_2 = A0_1.DictStoreHotRecommendItems
      L2_2 = A0_1.DictStoreMallGiftItems
      L3_2 = A0_1.DictStoreLotteryItems
      L4_2 = A0_1
      L5_2 = L4_2
      L4_2 = L4_2.RefreshServerItemInfo
      L4_2(L5_2)
      L4_2 = A0_1
      L5_2 = L4_2
      L4_2 = L4_2.CheckShopNewGetConfigResChanged
      L6_2 = L1_2
      L7_2 = L2_2
      L8_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      if L4_2 then
        A0_1._isDataChanged = true
        L4_2 = _ENV
        L5_2 = "[StoreServer] fOnShopNewGetConfigRes Sec self._isDataChanged = true"
        L4_2(L5_2)
      end
      L4_2 = A0_1
      L5_2 = L4_2
      L4_2 = L4_2.SendMandelDrawData
      L4_2(L5_2)
      L4_2 = A0_1
      L5_2 = L4_2
      L4_2 = L4_2.SendBoxData
      L4_2(L5_2)
      L4_2 = A0_1.Events
      L4_2 = L4_2.evtStoreDataRefresh
      L5_2 = L4_2
      L4_2 = L4_2.Invoke
      L4_2(L5_2)
      L4_2 = A0_1
      L5_2 = L4_2
      L4_2 = L4_2.SendHeroDrawData
      L4_2(L5_2)
      L4_2 = A0_1
      L5_2 = L4_2
      L4_2 = L4_2.SendShopGetClickedRedDotReqWithoutInvoke
      L4_2(L5_2)
    else
      L1_2 = _UPVALUE4_
      L2_2 = "[StoreServer] fOnShopNewGetConfigRes res.result:"
      L3_2 = _UPVALUE1_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE2_
    if L1_2 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.AddRefreshCount
      L1_2(L2_2)
    end
    L1_2 = A0_1.hasSetReddotTreeFirstTime
    if not L1_2 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.SetReddotTree
      L1_2(L2_2)
      A0_1.hasSetReddotTreeFirstTime = true
    end
  end

  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSShopNewGetConfigReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 2406-2457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopGetLuckyNestConfigReq]
StoreServer.SendShopGetLuckyNestConfigReq = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnShopGetLuckyNestConfigRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_1.nmEndTime
    L2_2 = A0_2.result
    if L2_2 == 0 then
      L2_2 = _UPVALUE3_
      if L2_2 then
        L2_2 = A0_1.nmBeginTime
        if L2_2 ~= nil then
          L2_2 = A0_1.nmBeginTime
          if L2_2 ~= 0 then
            goto lbl_28
          end
        end
        L2_2 = A0_2.BeginTimeSt
        if 0 < L2_2 then
          A0_1._isDataChanged = true
          L2_2 = _ENV
          L3_2 = "[StoreServer] fOnShopGetLuckyNestConfigRes first self._isDataChanged = true"
          L2_2(L3_2)
        end
      end
      ::lbl_28::
      L2_2 = A0_1
      L3_2 = L2_2
      L2_2 = L2_2.GetNMHasSearched
      L2_2 = L2_2(L3_2)
      L3_2 = false
      L4_2 = A0_2.TimesOfHiddenBox
      A0_1.nmTimesOfHiddenBox = L4_2
      L4_2 = A0_2.RefreshLimit
      A0_1.nmRefreshLimit = L4_2
      L4_2 = A0_2.BeginTimeSt
      A0_1.nmBeginTime = L4_2
      L4_2 = A0_2.EndTimeSt
      A0_1.nmEndTime = L4_2
      L4_2 = A0_2.bonus_items
      A0_1.nmBonusItems = L4_2
      L4_2 = A0_2.special_items
      A0_1.nmSpecialItems = L4_2
      L4_2 = A0_2.back_items
      A0_1.nmBackItems = L4_2
      L4_2 = A0_2.free_buff
      A0_1.nmFreeBuff = L4_2
      L4_2 = A0_1.LuckNestRandomData
      L5_2 = A0_2.nest
      L4_2.nest = L5_2
      L4_2 = A0_1.LuckNestRandomData
      L5_2 = A0_2.egg
      L4_2.egg = L5_2
      L4_2 = A0_1.nextRefreshTime
      L5_2 = A0_2.next_refresh_time
      if L4_2 ~= L5_2 then
        L3_2 = true
      end
      L4_2 = A0_2.next_refresh_time
      A0_1.nextRefreshTime = L4_2
      L4_2 = A0_1
      L5_2 = L4_2
      L4_2 = L4_2.SetLuckyNestBoughtGoods
      L4_2(L5_2)
      if L2_2 == true then
        L4_2 = A0_1
        L5_2 = L4_2
        L4_2 = L4_2.GetNMHasSearched
        L4_2 = L4_2(L5_2)
        if L4_2 == false then
          L4_2 = A0_1.Events
          L4_2 = L4_2.evStoreRefreshLN
          L5_2 = L4_2
          L4_2 = L4_2.Invoke
          L4_2(L5_2)
          L4_2 = A0_1.Events
          L4_2 = L4_2.evtStoreReddotChanged
          L5_2 = L4_2
          L4_2 = L4_2.Invoke
          L4_2(L5_2)
        end
      end
      if L3_2 then
        L4_2 = A0_1.Events
        L4_2 = L4_2.evStoreNextRefreshTimeLN
        L5_2 = L4_2
        L4_2 = L4_2.Invoke
        L4_2(L5_2)
      end
    else
      L2_2 = _UPVALUE4_
      L3_2 = "[StoreServer] fOnShopGetLuckyNestConfigRes res.result:"
      L4_2 = _UPVALUE1_.tostring
      L5_2 = A0_2.result
      L4_2 = L4_2(L5_2)
      L3_2 = L3_2 .. L4_2
      L2_2(L3_2)
    end
    L2_2 = _UPVALUE3_
    if L2_2 and L1_2 and L1_2 ~= 0 then
      L2_2 = _UPVALUE1_.Facade
      L2_2 = L2_2.ClockManager
      L3_2 = L2_2
      L2_2 = L2_2.GetLocalTimestamp
      L2_2 = L2_2(L3_2)
      if L1_2 < L2_2 then
        A0_1._isDataChanged = true
        L2_2 = _ENV
        L3_2 = "[StoreServer] fOnShopGetLuckyNestConfigRes Sec self._isDataChanged = true"
        L2_2(L3_2)
      end
    end
    L2_2 = _UPVALUE3_
    if L2_2 then
      L2_2 = A0_1
      L3_2 = L2_2
      L2_2 = L2_2.AddRefreshCount
      L2_2(L3_2)
    end
  end

  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSShopGetLuckyNestConfigReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 2459-2479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopRaffleLuckyNestReq]
StoreServer.SendShopRaffleLuckyNestReq = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnShopRaffleLuckyNestRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.RefreshLimit
      A0_1.nmRefreshLimit = L1_2
      L1_2 = A0_2.bonus_items
      A0_1.nmBonusItems = L1_2
      L1_2 = A0_2.special_items
      A0_1.nmSpecialItems = L1_2
      L1_2 = A0_2.back_items
      A0_1.nmBackItems = L1_2
      L1_2 = A0_2.free_buff
      A0_1.nmFreeBuff = L1_2
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.GetLuckyNestGoods
      L1_2(L2_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreReddotChanged
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L1_2(L2_2)
    else
      L1_2 = _UPVALUE3_
      L2_2 = "[StoreServer] fOnShopRaffleLuckyNestRes res.result:"
      L3_2 = _UPVALUE1_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSShopRaffleLuckyNestReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2481-2503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopGetSpecialBackInfoReq]
StoreServer.SendShopGetSpecialBackInfoReq = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1.has_cur_special_back
  if L1_1 ~= true then
    L1_1 = _ENV
    L2_1 = "[StoreServer] SendShopGetSpecialBackInfoReq has_cur_special_back == false:"
    L1_1(L2_1)
    return
  end

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _UPVALUE0_
    L2_2 = "[StoreServer] SendShopGetSpecialBackInfo res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.cur_special_back_config
      A0_1.specialback_config = L1_2
      L1_2 = A0_2.cur_items
      A0_1.specialback_cur_items = L1_2
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.RefreshServerSpecialBackInfo
      L1_2(L2_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBuyMarketUpdate
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L1_2(L2_2)
    else
      L1_2 = _ENV
      L2_2 = "[StoreServer] SendShopGetSpecialBackInfo res.result:"
      L3_2 = _UPVALUE1_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L2_1 = _UPVALUE2_.pb
  L2_1 = L2_1.CSShopGetSpecialBackInfoReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2505-2509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ResetRefreshStoreData]
StoreServer.ResetRefreshStoreData = function(A0_1)
  local L1_1
  A0_1._inStoreRefreshProcess = false
  A0_1._needRefreshCount = 0
  A0_1._isDataChanged = false
end

-- Original source =?, lines 2511-2523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:AddRefreshCount]
StoreServer.AddRefreshCount = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._needRefreshCount
  L1_1 = L1_1 + 1
  A0_1._needRefreshCount = L1_1
  L1_1 = _ENV
  L2_1 = "StoreServer:AddRefreshCount()"
  L3_1 = A0_1._needRefreshCount
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._needRefreshCount
  if L1_1 == 3 then
    L1_1 = A0_1._isDataChanged
    if L1_1 then
      L1_1 = A0_1.Events
      L1_1 = L1_1.evtStoreRefresh
      L2_1 = L1_1
      L1_1 = L1_1.Invoke
      L1_1(L2_1)
      A0_1._isDataChanged = false
    end
    A0_1._needRefreshCount = 0
    A0_1._inStoreRefreshProcess = false
    L1_1 = _ENV
    L2_1 = "StoreServer:AddRefreshCount() invoke evtStoreRefresh"
    L1_1(L2_1)
  end
end

-- Original source =?, lines 2525-2537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:RefreshServerSpecialBackInfo]
StoreServer.RefreshServerSpecialBackInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = {}
  A0_1.DictStoreSpecialBackItems = L1_1
  L1_1 = pairs
  L2_1 = A0_1.specialback_cur_items
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = A0_1.DictStoreSpecialBackItems
    L7_1 = L5_1.RewardItem
    L6_1 = L6_1[L7_1]
    if L6_1 then
      L6_1 = A0_1.DictStoreSpecialBackItems
      L7_1 = L5_1.RewardItem
      L6_1 = L6_1[L7_1]
      L7_1 = L6_1
      L6_1 = L6_1.RefreshServerInfo
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
    else
      L7_1 = A0_1
      L6_1 = A0_1.GetSpecialBackClientByRewardItemID
      L8_1 = L5_1.RewardItem
      L6_1 = L6_1(L7_1, L8_1)
      if L6_1 ~= nil then
        L7_1 = A0_1.DictStoreSpecialBackItems
        L8_1 = L5_1.RewardItem
        L9_1 = _UPVALUE1_
        L10_1 = L9_1
        L9_1 = L9_1.New
        L11_1 = L5_1
        L12_1 = L6_1
        L9_1 = L9_1(L10_1, L11_1, L12_1)
        L7_1[L8_1] = L9_1
      end
    end
  end
end

-- Original source =?, lines 2539-2560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopGetClickedRedDotReq]
StoreServer.SendShopGetClickedRedDotReq = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnShopGetClickedRedDotRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE1_.pairs
      L2_2 = A0_2.red_dot_list
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = L5_2.shop_id
        if 0 < L6_2 then
          L6_2 = A0_1.DictStoreRedDot
          L7_2 = L5_2.shop_id
          L8_2 = L5_2.red_dot_list
          L6_2[L7_2] = L8_2
        end
      end
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreReddotChanged
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L1_2(L2_2)
    else
      L1_2 = _UPVALUE3_
      L2_2 = "[StoreServer] fOnShopGetClickedRedDotRes res.result:"
      L3_2 = _UPVALUE1_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSShopGetClickedRedDotReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2562-2584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopGetClickedRedDotReqWithoutInvoke]
StoreServer.SendShopGetClickedRedDotReqWithoutInvoke = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnShopGetClickedRedDotRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE1_.pairs
      L2_2 = A0_2.red_dot_list
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = L5_2.shop_id
        if 0 < L6_2 then
          L6_2 = A0_1.DictStoreRedDot
          L7_2 = L5_2.shop_id
          L8_2 = L5_2.red_dot_list
          L6_2[L7_2] = L8_2
        end
      end
    else
      L1_2 = _UPVALUE3_
      L2_2 = "[StoreServer] fOnShopGetClickedRedDotRes res.result:"
      L3_2 = _UPVALUE1_.tostring
      L4_2 = A0_2.result
      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2)
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    end
  end

  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSShopGetClickedRedDotReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_
  L4_1 = "[StoreServer] SendShopGetClickedRedDotReqWithoutInvoke"
  L3_1(L4_1)
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2586-2611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ReportStoreClickRedDot]
StoreServer.ReportStoreClickRedDot = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  if A1_1 == nil or A2_1 == nil then
    return
  end
  L3_1 = A0_1.DictStoreRedDot
  L3_1 = L3_1[A1_1]
  if L3_1 == nil then
    L3_1 = A0_1.DictStoreRedDot
    L4_1 = {}
    L3_1[A1_1] = L4_1
  end
  L3_1 = table
  L3_1 = L3_1.insert
  L4_1 = A0_1.DictStoreRedDot
  L4_1 = L4_1[A1_1]
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
  L3_1 = A0_1.Events
  L3_1 = L3_1.evtStoreReddotChanged
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L3_1(L4_1)

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE0_
      L2_2 = "[StoreServer] fOnShopClickRedDotRes res.result:"
      L3_2 = tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    else
      L1_2 = _UPVALUE2_
      L2_2 = "[StoreServer] fOnShopClickRedDotRes res.result:"
      L3_2 = tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSShopClickRedDotReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.shop_id = A1_1
  L4_1.red_dot_key = A2_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L8_1 = {}
  L8_1.bEnableHighFrequency = true
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 2614-2641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetAllStoreProductInfo]
StoreServer.GetAllStoreProductInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = {}
  L3_1 = A0_1.DictStoreMallGiftItems
  if L3_1 ~= nil then
    L3_1 = pairs
    L4_1 = A0_1.DictStoreMallGiftItems
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1.IsCash
      if L8_1 == 1 then
        L8_1 = L7_1.ProductID
        if L8_1 ~= nil then
          L8_1 = L7_1.IsBlocked
          if L8_1 ~= 1 then
            L8_1 = L7_1.UpType
            if L8_1 ~= 3 then
              L8_1 = table
              L8_1 = L8_1.insert
              L9_1 = L2_1
              L10_1 = L7_1.ProductID
              L8_1(L9_1, L10_1)
            end
          end
        end
      end
    end
  end
  L3_1 = A0_1.season_special_id
  if L3_1 then
    L3_1 = pairs
    L4_1 = A0_1.season_special_id
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = A0_1.DictStoreHotRecommendItems
      L8_1 = L8_1[L7_1]
      if L8_1 then
        L9_1 = L8_1.ProductID
        if L9_1 then
          L9_1 = table
          L9_1 = L9_1.insert
          L10_1 = L2_1
          L11_1 = L8_1.ProductID
          L9_1(L10_1, L11_1)
        end
      end
    end
  end
  if A1_1 then
    L3_1 = pairs
    L4_1 = A1_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = L2_1
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
    end
  end
  return L2_1
end

-- Original source =?, lines 2643-2676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopGetBuyRecordReq]
StoreServer.SendShopGetBuyRecordReq = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnCSShopGetBuyRecordRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.season_pack_offline_st
      L2_2 = A0_2.hot_recommendation_records
      A0_1.hot_recommendation_records = L2_2
      L2_2 = A0_2.mall_gift_records
      A0_1.mall_gift_records = L2_2
      L2_2 = A0_2.open_lottery_records
      A0_1.open_lottery_records = L2_2
      L2_2 = A0_2.bhd_list
      A0_1.bhd_list = L2_2
      L2_2 = A0_2.pv_play_list
      A0_1.pv_play_list = L2_2
      L2_2 = A0_2.season_special_id
      A0_1.season_special_id = L2_2
      L2_2 = A0_2.season_pack_offline_st
      A0_1.season_pack_offline_st = L2_2
      L2_2 = A0_1.season_pack_offline_st
      if L2_2 then
        L2_2 = A0_1.season_pack_offline_st
        if 0 < L2_2 then
          L2_2 = _UPVALUE3_
          L3_2 = "[StoreServer] fOnCSShopGetBuyRecordRes season_pack_offline_st"
          L4_2 = A0_1.season_pack_offline_st
          L2_2(L3_2, L4_2)
          L2_2 = A0_1
          L3_2 = L2_2
          L2_2 = L2_2.RefreshSeasonSpecial
          L2_2(L3_2)
          if L1_2 == nil or L1_2 == 0 then
            L2_2 = _UPVALUE3_
            L3_2 = "[StoreServer] fOnCSShopGetBuyRecordRes season_pack_offline_st_pre"
            L4_2 = L1_2
            L2_2(L3_2, L4_2)
            L2_2 = _UPVALUE1_.Timer
            L2_2 = L2_2.DelayCall
            L3_2 = 0
            
            function L4_2()
              local L0_3, L1_3
              L0_3 = _UPVALUE0_.Server
              L0_3 = L0_3.StoreServer
              L0_3 = L0_3.Events
              L0_3 = L0_3.evtStoreRefresh
              L1_3 = L0_3
              L0_3 = L0_3.Invoke
              L0_3(L1_3)
            end
            
            L2_2(L3_2, L4_2)
          end
        end
      end
      L2_2 = A0_1.Events
      L2_2 = L2_2.evtStoreBuyRecordUpdate
      L3_2 = L2_2
      L2_2 = L2_2.Invoke
      L2_2(L3_2)
    else
      L1_2 = _ENV
      L2_2 = "[StoreServer] fOnCSShopGetBuyRecordRes res.result:"
      L3_2 = _UPVALUE1_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSShopGetBuyRecordReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L3_1.source = A1_1
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 2678-2723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopBuyLuckyNestItemReq]
StoreServer.SendShopBuyLuckyNestItemReq = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnCSShopBuyLuckyNestItemRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.LuckyNestBuyRecord
      if not L1_2 then
        L1_2 = {}
        A0_1.LuckyNestBuyRecord = L1_2
      end
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.SendShopGetLuckyNestConfigReq
      L1_2(L2_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBuyLuckyNestSuc
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.change
      L1_2(L2_2, L3_2)
    else
      L1_2 = _ENV
      L2_2 = "[StoreServer] fOnCSShopBuyLuckyNestItemRes res.result:"
      L3_2 = _UPVALUE1_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L7_1 = _UPVALUE1_.pb
  L7_1 = L7_1.CSShopBuyLuckyNestItemReq
  L8_1 = L7_1
  L7_1 = L7_1.New
  L7_1 = L7_1(L8_1)
  L7_1.item_id = A1_1
  L7_1.currency_type = A2_1
  L7_1.price = A3_1
  L7_1.currency_type_substitute = A4_1
  L7_1.price_substitute = A5_1
  L8_1 = A3_1 + A5_1
  L10_1 = A0_1
  L9_1 = A0_1.GetToPayMoney
  L11_1 = A2_1
  L12_1 = A4_1
  L13_1 = L8_1
  L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
  if 0 < L9_1 then
    L10_1 = {}
    L11_1 = {}
    L13_1 = A0_1
    L12_1 = A0_1.GetTimeLimitComsumeCouponId
    L12_1 = L12_1(L13_1)
    L11_1.currency_type = L12_1
    L11_1.price = L9_1
    L10_1[1] = L11_1
    L7_1.replace_tickets = L10_1
  end
  L11_1 = L7_1
  L10_1 = L7_1.Request
  L12_1 = L6_1
  L13_1 = {}
  L13_1.bEnableHighFrequency = true
  L10_1(L11_1, L12_1, L13_1)
end

-- Original source =?, lines 2730-2751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetIsStorePvPlayed]
StoreServer.GetIsStorePvPlayed = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = false
  L3_1 = A0_1.pv_play_list
  if L3_1 ~= nil then
    L3_1 = ipairs
    L4_1 = A0_1.pv_play_list
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      if A1_1 ~= L7_1 then
        L8_1 = tostring
        L9_1 = L7_1
        L8_1 = L8_1(L9_1)
        if A1_1 ~= L8_1 then
          goto lbl_18
        end
      end
      L2_1 = true
      do break end
      ::lbl_18::
    end
  end
  L3_1 = A0_1.exists
  if L3_1 ~= nil and L2_1 == false then
    L3_1 = pairs
    L4_1 = A0_1.exists
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = tostring
      L9_1 = L6_1
      L8_1 = L8_1(L9_1)
      if A1_1 == L8_1 then
        L2_1 = true
        break
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 2754-2786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:AddPlayedPV2List]
StoreServer.AddPlayedPV2List = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnCSShopAddPVPlayListRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
    else
      L1_2 = _UPVALUE2_
      L2_2 = "[StoreServer] fOnCSShopAddPVPlayListRes res.result:"
      L3_2 = _UPVALUE1_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L3_1 = A0_1.pv_play_list
  if L3_1 == nil then
    L3_1 = {}
    A0_1.pv_play_list = L3_1
    L3_1 = {}
    A0_1.exists = L3_1
  else
    L3_1 = A0_1.exists
    if L3_1 == nil then
      L3_1 = {}
      A0_1.exists = L3_1
      L3_1 = _UPVALUE1_.ipairs
      L4_1 = A0_1.pv_play_list
      L3_1, L4_1, L5_1 = L3_1(L4_1)
      for L6_1, L7_1 in L3_1, L4_1, L5_1 do
        L8_1 = A0_1.exists
        L8_1[L7_1] = true
      end
    end
  end
  L3_1 = A0_1.exists
  L3_1 = L3_1[A1_1]
  if not L3_1 then
    L3_1 = _UPVALUE1_.table
    L3_1 = L3_1.insert
    L4_1 = A0_1.pv_play_list
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    L3_1 = A0_1.exists
    L3_1[A1_1] = true
    L3_1 = _UPVALUE1_.pb
    L3_1 = L3_1.CSShopAddPVPlayListReq
    L4_1 = L3_1
    L3_1 = L3_1.New
    L3_1 = L3_1(L4_1)
    L4_1 = A0_1.pv_play_list
    L3_1.tab_id_list = L4_1
    L5_1 = L3_1
    L4_1 = L3_1.Request
    L6_1 = L2_1
    L4_1(L5_1, L6_1)
  end
  L3_1 = _UPVALUE1_.ipairs
  L4_1 = A0_1.pv_play_list
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _ENV
    L9_1 = "[StoreServer:AddPlayedPV2List] Current Played PV List VideoName:"
    L10_1 = _UPVALUE1_.tostring
    L11_1 = L7_1
    L10_1 = L10_1(L11_1)
    L9_1 = L9_1 .. L10_1
    L8_1(L9_1)
  end
end

-- Original source =?, lines 2795-2839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopBuyHotRecommendationReq]
StoreServer.SendShopBuyHotRecommendationReq = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1)
  local L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1

  function L8_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnCSShopBuyHotRecommendationRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBuyHotRecommendationSuc
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.change
      L4_2 = false
      L5_2 = nil
      L1_2(L2_2, L3_2, L4_2, L5_2)
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.SendShopGetBuyRecordReq
      L1_2(L2_2)
    else
      L1_2 = A0_2.result
      if L1_2 == 156015 then
        L1_2 = A0_1
        L2_2 = L1_2
        L1_2 = L1_2.SendShopGetBuyRecordReq
        L1_2(L2_2)
        L1_2 = _UPVALUE3_
        L2_2 = "[StoreServer] fOnCSShopBuyHotRecommendationRes self:SendShopGetBuyRecordReq()"
        L1_2(L2_2)
      end
    end
  end

  L9_1 = _ENV
  L10_1 = _UPVALUE1_.string
  L10_1 = L10_1.format
  L11_1 = "[StoreServer] SendShopBuyHotRecommendationReq tab_id:%d currency_type:%d price:%d price_substitute:%d"
  L12_1 = A1_1
  L13_1 = A4_1
  L14_1 = A5_1
  L15_1 = A7_1
  L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
  L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  L9_1 = _UPVALUE1_.pb
  L9_1 = L9_1.CSShopBuyHotRecommendationReq
  L10_1 = L9_1
  L9_1 = L9_1.New
  L9_1 = L9_1(L10_1)
  L9_1.tab_id = A1_1
  L9_1.banner_type = A2_1
  if A3_1 ~= nil then
    L10_1 = #A3_1
    if 0 < L10_1 then
      L9_1.item_ids = A3_1
    end
  end
  L9_1.currency_type = A4_1
  L9_1.price = A5_1
  L9_1.currency_type_substitute = A6_1
  L9_1.price_substitute = A7_1
  L10_1 = A5_1 + A7_1
  L12_1 = A0_1
  L11_1 = A0_1.GetToPayMoney
  L13_1 = A4_1
  L14_1 = A6_1
  L15_1 = L10_1
  L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1)
  if 0 < L11_1 then
    L12_1 = {}
    L13_1 = {}
    L15_1 = A0_1
    L14_1 = A0_1.GetTimeLimitComsumeCouponId
    L14_1 = L14_1(L15_1)
    L13_1.currency_type = L14_1
    L13_1.price = L11_1
    L12_1[1] = L13_1
    L9_1.replace_tickets = L12_1
  end
  L13_1 = L9_1
  L12_1 = L9_1.Request
  L14_1 = L8_1
  L15_1 = {}
  L15_1.bShowErrTip = true
  L12_1(L13_1, L14_1, L15_1)
end

-- Original source =?, lines 2846-2881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopBuyBuyMallGiftReq]
StoreServer.SendShopBuyBuyMallGiftReq = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1

  function L7_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnCSShopBuyMallGiftRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBuyMallGiftSuc
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.change
      L4_2 = false
      L5_2 = nil
      L1_2(L2_2, L3_2, L4_2, L5_2)
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.SendShopGetBuyRecordReq
      L1_2(L2_2)
    else
    end
  end

  L8_1 = _ENV
  L9_1 = _UPVALUE1_.string
  L9_1 = L9_1.format
  L10_1 = "[StoreServer] SendShopBuyBuyMallGiftReq goods_id:%d currency_type:%d price:%d price_substitute:%d"
  L11_1 = A1_1
  L12_1 = A2_1
  L13_1 = A3_1
  L14_1 = A5_1
  L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1)
  L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  L8_1 = _UPVALUE1_.pb
  L8_1 = L8_1.CSShopBuyMallGiftReq
  L9_1 = L8_1
  L8_1 = L8_1.New
  L8_1 = L8_1(L9_1)
  L8_1.goods_id = A1_1
  L8_1.currency_type = A2_1
  L8_1.price = A3_1
  L8_1.currency_type_substitute = A4_1
  L8_1.price_substitute = A5_1
  L9_1 = A6_1 or L9_1
  if not A6_1 then
    L9_1 = 1
  end
  L8_1.num = L9_1
  L8_1.is_cash_buy = false
  L9_1 = A3_1 + A5_1
  L11_1 = A0_1
  L10_1 = A0_1.GetToPayMoney
  L12_1 = A2_1
  L13_1 = A4_1
  L14_1 = L9_1
  L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
  if 0 < L10_1 then
    L11_1 = {}
    L12_1 = {}
    L14_1 = A0_1
    L13_1 = A0_1.GetTimeLimitComsumeCouponId
    L13_1 = L13_1(L14_1)
    L12_1.currency_type = L13_1
    L12_1.price = L10_1
    L11_1[1] = L12_1
    L8_1.replace_tickets = L11_1
  end
  L12_1 = L8_1
  L11_1 = L8_1.Request
  L13_1 = L7_1
  L14_1 = {}
  L14_1.bShowErrTip = true
  L11_1(L12_1, L13_1, L14_1)
end

-- Original source =?, lines 2888-2928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopBuyBuyMallGiftUseCashReq]
StoreServer.SendShopBuyBuyMallGiftUseCashReq = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

  function L5_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnCSShopBuyMallGiftRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBuyMallGiftSuc
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.change
      L4_2 = A0_2.is_cash_buy
      L5_2 = A0_2.midas_result_info
      L1_2(L2_2, L3_2, L4_2, L5_2)
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.SendShopGetBuyRecordReq
      L1_2(L2_2)
    else
      L1_2 = _UPVALUE1_.Server
      L1_2 = L1_2.PayServer
      L1_2 = L1_2.Events
      L1_2 = L1_2.evtOnPayServerError
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
    end
  end

  L6_1 = _ENV
  L7_1 = _UPVALUE1_.string
  L7_1 = L7_1.format
  L8_1 = "[StoreServer] SendShopBuyBuyMallGiftUseCashReq goods_id:%d "
  L9_1 = A1_1
  L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L7_1(L8_1, L9_1)
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L6_1 = _UPVALUE1_.pb
  L6_1 = L6_1.CSShopBuyMallGiftReq
  L7_1 = L6_1
  L6_1 = L6_1.New
  L6_1 = L6_1(L7_1)
  L6_1.goods_id = A1_1
  L6_1.currency_type = 0
  L6_1.price = 0
  L6_1.currency_type_substitute = 0
  L6_1.price_substitute = 0
  L6_1.num = 1
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.SDKInfoServer
  L8_1 = L7_1
  L7_1 = L7_1.GetGlobalRiskCtrlCheck
  L7_1 = L7_1(L8_1)
  L8_1 = _UPVALUE1_.pb
  L8_1 = L8_1.CSBuyGoodsReq
  L9_1 = L8_1
  L8_1 = L8_1.New
  L8_1 = L8_1(L9_1)
  L8_1.product_id = A2_1
  L8_1.quantity = 1
  L8_1.discount = 0
  L8_1.provide_midas_appid = A3_1
  L8_1.pay_channel = A4_1
  L8_1.delta = 0
  L8_1.need_riskctl_check = L7_1
  L6_1.CashBuyReq = L8_1
  L6_1.is_cash_buy = true
  L10_1 = L6_1
  L9_1 = L6_1.Request
  L11_1 = L5_1
  L12_1 = {}
  L12_1.bShowErrTip = true
  L9_1(L10_1, L11_1, L12_1)
end

-- Original source =?, lines 2936-2970.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopBuyMarketReq]
StoreServer.SendShopBuyMarketReq = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1

  function L7_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnCSShopBuyMallGiftRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBuyMarketSuc
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.change
      L4_2 = false
      L5_2 = nil
      L1_2(L2_2, L3_2, L4_2, L5_2)
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.SendShopGetSpecialBackInfoReq
      L1_2(L2_2)
    else
    end
  end

  L8_1 = _ENV
  L9_1 = _UPVALUE1_.string
  L9_1 = L9_1.format
  L10_1 = "[StoreServer] SendShopBuyMarketReq item_id:%d currency_type:%d price:%d price_substitute:%d"
  L11_1 = A2_1
  L12_1 = A3_1
  L13_1 = A4_1
  L14_1 = A6_1
  L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1)
  L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  L8_1 = _UPVALUE1_.pb
  L8_1 = L8_1.CSShopBuySpecialBackItemReq
  L9_1 = L8_1
  L8_1 = L8_1.New
  L8_1 = L8_1(L9_1)
  L8_1.SpecialBackId = A1_1
  L8_1.item_id = A2_1
  L8_1.currency_type = A3_1
  L8_1.price = A4_1
  L8_1.currency_type_substitute = A5_1
  L8_1.price_substitute = A6_1
  L9_1 = A4_1 + A6_1
  L11_1 = A0_1
  L10_1 = A0_1.GetToPayMoney
  L12_1 = A3_1
  L13_1 = A5_1
  L14_1 = L9_1
  L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
  if 0 < L10_1 then
    L11_1 = {}
    L12_1 = {}
    L14_1 = A0_1
    L13_1 = A0_1.GetTimeLimitComsumeCouponId
    L13_1 = L13_1(L14_1)
    L12_1.currency_type = L13_1
    L12_1.price = L10_1
    L11_1[1] = L12_1
    L8_1.replace_tickets = L11_1
  end
  L12_1 = L8_1
  L11_1 = L8_1.Request
  L13_1 = L7_1
  L11_1(L12_1, L13_1)
end

-- Original source =?, lines 2972-2993.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendShopBuyBHDReq]
StoreServer.SendShopBuyBHDReq = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

  function L7_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] fOnCSShopBuyHotRecommendationRes res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBuyMallGiftSuc
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.change
      L4_2 = false
      L5_2 = nil
      L1_2(L2_2, L3_2, L4_2, L5_2)
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.SendShopGetBuyRecordReq
      L1_2(L2_2)
    else
    end
  end

  L8_1 = _ENV
  L9_1 = _UPVALUE1_.string
  L9_1 = L9_1.format
  L10_1 = "[StoreServer] SendShopBuyBHDReq goods_id:%d currency_type:%d price:%d"
  L11_1 = A1_1
  L12_1 = A2_1
  L13_1 = A3_1
  L9_1, L10_1, L11_1, L12_1, L13_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
  L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
  L8_1 = _UPVALUE1_.pb
  L8_1 = L8_1.CSShopBuyMallBHDReq
  L9_1 = L8_1
  L8_1 = L8_1.New
  L8_1 = L8_1(L9_1)
  L8_1.goods_id = A1_1
  L8_1.currency_type = A2_1
  L8_1.price = A3_1
  L8_1.currency_type_substitute = A4_1
  L8_1.price_substitute = A5_1
  L8_1.num = A6_1
  L10_1 = L8_1
  L9_1 = L8_1.Request
  L11_1 = L7_1
  L9_1(L10_1, L11_1)
end

-- Original source =?, lines 2997-3054.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ReqAllStoreItemConfig]
StoreServer.ReqAllStoreItemConfig = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

  function L1_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
    L2_2 = A1_2.time
    if L2_2 == 1 then
      L2_2 = A0_2.version_info
      if L2_2 ~= nil then
        L2_2 = A0_2.version_info
        L2_2 = L2_2.ver
        L3_2 = A0_1._shopConfigServerVersion
        if L2_2 == L3_2 then
          L3_2 = A1_2
          L2_2 = A1_2.Reset
          L2_2(L3_2)
          L2_2 = A0_1
          L3_2 = L2_2
          L2_2 = L2_2.ReqShopBuyRecord
          L2_2(L3_2)
          L2_2 = _ENV
          L3_2 = "[StoreServer] ReqAllStoreItemData fOnPartResCallback version_info not change:"
          L4_2 = A0_1._shopConfigServerVersion
          L2_2(L3_2, L4_2)
          return
        else
          L2_2 = A0_2.version_info
          L2_2 = L2_2.ver
          A0_1._shopConfigServerVersion = L2_2
          L2_2 = _ENV
          L3_2 = "[StoreServer] ReqAllStoreItemData fOnGetStoreItemRes version_info change:"
          L4_2 = A0_1._shopConfigServerVersion
          L2_2(L3_2, L4_2)
        end
      end
    end
    L2_2 = A0_2.result
    if L2_2 == 0 then
      L2_2 = _UPVALUE2_.ipairs
      L3_2 = A0_2.goods_list
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = A0_1._storeItemList
        L8_2 = L6_2.shop_id
        L7_2 = L7_2[L8_2]
        if L7_2 then
          L7_2 = A0_1._storeItemList
          L8_2 = L6_2.shop_id
          L7_2 = L7_2[L8_2]
          L8_2 = L7_2
          L7_2 = L7_2.RefreshServerInfo
          L9_2 = L6_2
          L7_2(L8_2, L9_2)
          L7_2 = A0_1._storeItemIdDic
          L8_2 = L6_2.goods_id
          L9_2 = L6_2.shop_id
          L7_2[L8_2] = L9_2
        else
          L7_2 = A0_1._storeItemList
          L8_2 = L6_2.shop_id
          L9_2 = _UPVALUE3_
          L10_2 = L9_2
          L9_2 = L9_2.New
          L11_2 = L6_2
          L12_2 = A0_1._storeClientConfig
          L13_2 = _UPVALUE2_.tostring
          L14_2 = L6_2.shop_id
          L13_2 = L13_2(L14_2)
          L12_2 = L12_2[L13_2]
          L9_2 = L9_2(L10_2, L11_2, L12_2)
          L7_2[L8_2] = L9_2
          L7_2 = A0_1._storeItemIdDic
          L8_2 = L6_2.goods_id
          L9_2 = L6_2.shop_id
          L7_2[L8_2] = L9_2
        end
      end
    else
      L2_2 = _UPVALUE4_
      L3_2 = "[StoreServer] ReqAllStoreItemData fOnGetStoreItemRes fail result:"
      L4_2 = A0_2.result
      L2_2(L3_2, L4_2)
    end
    L2_2 = A0_2.is_finish
    if L2_2 then
      L2_2 = A0_1
      L3_2 = L2_2
      L2_2 = L2_2.ReqShopBuyRecord
      L2_2(L3_2)
    end
  end

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = _UPVALUE0_
    L2_2 = "[StoreServer] ReqAllStoreItemData fOnSuccessCallback total times:"
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = _UPVALUE0_
    L2_2 = "[StoreServer] ReqAllStoreItemData fOnFailureCallback get times:"
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end

  L4_1 = _UPVALUE1_.pb
  L4_1 = L4_1.CSShopGetConfigReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L5_1 = {}
  L5_1.start_index = 0
  L5_1.get_num = 100
  L5_1.time = 0
  L5_1.reqIns = L4_1
  L5_1.fOnSuccessCallback = L2_1
  L5_1.fOnFailureCallback = L3_1
  L7_1 = L4_1
  L6_1 = L4_1.PartRequest
  L8_1 = L1_1
  L9_1 = {}
  L9_1.maxWaitTime = 10
  L10_1 = nil
  L11_1 = L5_1
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
end

-- Original source =?, lines 3057-3068.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ReqShopBuyRecord]
StoreServer.ReqShopBuyRecord = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.RefreshShopBuyRecord
      L3_2 = A0_2.record_list
      L1_2(L2_2, L3_2)
    else
      L1_2 = _ENV
      L2_2 = "[StoreServer] ReqShopBuyRecord res.result:"
      L3_2 = _UPVALUE2_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
    L1_2 = A0_1.Events
    L1_2 = L1_2.evtStoreDataChanged
    L2_2 = L1_2
    L1_2 = L1_2.Invoke
    L1_2(L2_2)
  end

  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSShopGetRecordReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 3071-3093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:RefreshShopBuyRecord]
StoreServer.RefreshShopBuyRecord = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  if A1_1 == nil then
    return
  end
  L2_1 = ipairs
  L3_1 = A1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = A0_1._storeItemList
    L8_1 = L6_1.shop_id
    L7_1 = L7_1[L8_1]
    if L7_1 then
      L7_1 = A0_1._storeItemList
      L8_1 = L6_1.shop_id
      L7_1 = L7_1[L8_1]
      L8_1 = L7_1
      L7_1 = L7_1.RefreshServerRecordInfo
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
    L7_1 = L6_1.pay_list
    if L7_1 ~= nil then
      L7_1 = ipairs
      L8_1 = L6_1.pay_list
      L7_1, L8_1, L9_1 = L7_1(L8_1)
      for L10_1, L11_1 in L7_1, L8_1, L9_1 do
        L12_1 = L11_1.batch_item_list
        if L12_1 ~= nil then
          L12_1 = ipairs
          L13_1 = L11_1.batch_item_list
          L12_1, L13_1, L14_1 = L12_1(L13_1)
          for L15_1, L16_1 in L12_1, L13_1, L14_1 do
            L18_1 = A0_1
            L17_1 = A0_1.GetStoreItemByItemId
            L19_1 = L16_1
            L17_1 = L17_1(L18_1, L19_1)
            if L17_1 then
              L19_1 = L17_1
              L18_1 = L17_1.MarkBuyRecord
              L18_1(L19_1)
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 3103-3130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ReqBuy]
StoreServer.ReqBuy = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1)
  local L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

  function L8_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.RefreshShopBuyRecord
      L3_2 = A0_2.record_list
      L1_2(L2_2, L3_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBuySuc
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.change
      L1_2(L2_2, L3_2)
    else
      L1_2 = _ENV
      L2_2 = "[StoreServer] ReqBuy res.result:"
      L3_2 = _UPVALUE3_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L9_1 = _UPVALUE1_.setdefault
  L10_1 = A5_1
  L11_1 = 1
  L9_1 = L9_1(L10_1, L11_1)
  A5_1 = L9_1
  L9_1 = _UPVALUE1_.setdefault
  L10_1 = A6_1
  L11_1 = 0
  L9_1 = L9_1(L10_1, L11_1)
  A6_1 = L9_1
  L9_1 = _UPVALUE1_.pb
  L9_1 = L9_1.CSShopBuyReq
  L10_1 = L9_1
  L9_1 = L9_1.New
  L9_1 = L9_1(L10_1)
  L10_1 = {}
  L10_1.shopid = A1_1
  L10_1.payment_idx = A2_1
  L10_1.payment = A3_1
  L10_1.buy_num = A5_1
  L10_1.batch_buy_price = A6_1
  L10_1.own_list = A7_1
  L11_1 = {}
  L11_1[1] = L10_1
  L9_1.buy_list = L11_1
  L12_1 = L9_1
  L11_1 = L9_1.Request
  L13_1 = L8_1
  L11_1(L12_1, L13_1)
end

-- Original source =?, lines 3135-3154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ReqMutiBuy]
StoreServer.ReqMutiBuy = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  if A1_1 ~= nil then
    L3_1 = #A1_1
    if L3_1 ~= 0 then
      goto lbl_10
    end
  end
  L3_1 = _ENV
  L4_1 = "[StoreServer] ReqMutiBuy buyList is nil"
  L3_1(L4_1)
  do return end
  ::lbl_10::

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.RefreshShopBuyRecord
      L3_2 = A0_2.record_list
      L1_2(L2_2, L3_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBuySuc
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L1_2(L2_2)
    else
      L1_2 = _ENV
      L2_2 = "[StoreServer] ReqMutiBuy res.result:"
      L3_2 = _UPVALUE3_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L4_1 = _UPVALUE1_.pb
  L4_1 = L4_1.CSShopBuyReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.buy_list = A1_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 3164-3191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ReqFreePick]
StoreServer.ReqFreePick = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1)
  local L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

  function L8_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.RefreshShopBuyRecord
      L3_2 = A0_2.record_list
      L1_2(L2_2, L3_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBuySuc
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.change
      L1_2(L2_2, L3_2)
    else
      L1_2 = _ENV
      L2_2 = "[StoreServer] ReqBuy res.result:"
      L3_2 = _UPVALUE3_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L9_1 = _UPVALUE1_.setdefault
  L10_1 = A5_1
  L11_1 = 1
  L9_1 = L9_1(L10_1, L11_1)
  A5_1 = L9_1
  L9_1 = _UPVALUE1_.setdefault
  L10_1 = A6_1
  L11_1 = 0
  L9_1 = L9_1(L10_1, L11_1)
  A6_1 = L9_1
  L9_1 = _UPVALUE1_.pb
  L9_1 = L9_1.CSShopFreePickReq
  L10_1 = L9_1
  L9_1 = L9_1.New
  L9_1 = L9_1(L10_1)
  L10_1 = {}
  L10_1.shopid = A1_1
  L10_1.payment_idx = A2_1
  L10_1.payment = A3_1
  L10_1.buy_num = A5_1
  L10_1.batch_buy_price = A6_1
  L10_1.own_list = A7_1
  L11_1 = {}
  L11_1[1] = L10_1
  L9_1.pick_list = L11_1
  L12_1 = L9_1
  L11_1 = L9_1.Request
  L13_1 = L8_1
  L11_1(L12_1, L13_1)
end

-- Original source =?, lines 3193-3195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreItemList]
StoreServer.GetStoreItemList = function(A0_1)
  local L1_1
  L1_1 = A0_1._storeItemList
  return L1_1
end

-- Original source =?, lines 3200-3202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreItemByStoreItemId]
StoreServer.GetStoreItemByStoreItemId = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._storeItemList
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 3207-3209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreItemByItemId]
StoreServer.GetStoreItemByItemId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.GetStoreItemByStoreItemId
  L4_1 = A0_1._storeItemIdDic
  L4_1 = L4_1[A1_1]
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3212-3220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreBoxItem]
StoreServer.GetStoreBoxItem = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = 0
  L3_1 = GetItemConfigById
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = L3_1.ConnectedPool
    L2_1 = L4_1 or L2_1
    if not L4_1 then
      L2_1 = 0
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetStoreBoxByBoxID
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 3222-3265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreBoxByBoxID]
StoreServer.GetStoreBoxByBoxID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = pb
  L2_1 = L2_1.CSGetBoxInfoReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  if A1_1 == 0 then
    L3_1 = Server
    L3_1 = L3_1.SDKInfoServer
    L4_1 = L3_1
    L3_1 = L3_1.GetShouldBlockBrazilLootBox
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L3_1 = LuaGlobalEvents
      L3_1 = L3_1.evtServerShowTip
      L4_1 = L3_1
      L3_1 = L3_1.Invoke
      L5_1 = ServerTipCode
      L5_1 = L5_1.StoreBoxNotFound
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE1_
      L4_1 = "StoreServer:GetStoreBoxByBoxID"
      L3_1(L4_1)
      return
    end
  end
  L3_1 = A0_1._lotteryPoolId2BoxInfos
  L3_1 = L3_1[A1_1]
  if L3_1 then
    L3_1 = A0_1.Events
    L3_1 = L3_1.evtStoreBoxItem
    L4_1 = L3_1
    L3_1 = L3_1.Invoke
    L5_1 = A0_1._lotteryPoolId2BoxInfos
    L5_1 = L5_1[A1_1]
    L3_1(L4_1, L5_1)
    return
  end

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.lottery_records
      L2_2 = _UPVALUE1_
      L3_2 = {}
      L1_2[L2_2] = L3_2
      L1_2 = pairs
      L2_2 = A0_2.open_lottery_records
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = A0_1.lottery_records
        L7_2 = L5_2.lottery_id
        L6_2 = L6_2[L7_2]
        if L6_2 == nil then
          L6_2 = A0_1.lottery_records
          L7_2 = L5_2.lottery_id
          L8_2 = {}
          L6_2[L7_2] = L8_2
        end
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A0_1.lottery_records
        L8_2 = L5_2.lottery_id
        L7_2 = L7_2[L8_2]
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
      end
      L1_2 = A0_1._lotteryPoolId2BoxInfos
      if L1_2 == nil then
        L1_2 = {}
        A0_1._lotteryPoolId2BoxInfos = L1_2
      end
      L1_2 = pairs
      L2_2 = A0_2.info_list
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = A0_1._lotteryPoolId2BoxInfos
        L7_2 = L5_2.box_id
        L6_2[L7_2] = L5_2
      end
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreBoxItem
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_1._lotteryPoolId2BoxInfos
      L4_2 = _UPVALUE1_
      L3_2 = L3_2[L4_2]
      L1_2(L2_2, L3_2)
    else
      L1_2 = _UPVALUE3_
      L2_2 = "[StoreServer] fOnCSGetBoxInfoRes res.result:"
      L3_2 = tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L4_1 = {}
  L5_1 = A1_1
  L4_1[1] = L5_1
  L2_1.id_list = L4_1
  L2_1.source = 1
  L5_1 = L2_1
  L4_1 = L2_1.Request
  L6_1 = L3_1
  L7_1 = {}
  L7_1.bEnableHighFrequency = true
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 3268-3343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreBoxInfosByItemIDs]
StoreServer.GetStoreBoxInfosByItemIDs = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L3_1 = pb
  L3_1 = L3_1.CSGetBoxInfoReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  if A1_1 ~= nil then
    L4_1 = #A1_1
    if L4_1 ~= 0 then
      goto lbl_26
    end
  end
  L4_1 = Server
  L4_1 = L4_1.SDKInfoServer
  L5_1 = L4_1
  L4_1 = L4_1.GetShouldBlockBrazilLootBox
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = LuaGlobalEvents
    L4_1 = L4_1.evtServerShowTip
    L5_1 = L4_1
    L4_1 = L4_1.Invoke
    L6_1 = ServerTipCode
    L6_1 = L6_1.StoreBoxNotFound
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE1_
    L5_1 = "StoreServer:GetStoreBoxInfosByItemIDs"
    L4_1(L5_1)
    return
  end
  ::lbl_26::
  L4_1 = {}
  L5_1 = ipairs
  L6_1 = A1_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = 0
    L11_1 = _UPVALUE2_.GetItemConfigById
    L12_1 = L9_1
    L11_1 = L11_1(L12_1)
    if L11_1 then
      L12_1 = L11_1.ConnectedPool
      L10_1 = L12_1 or L10_1
      if not L12_1 then
        L10_1 = 0
      end
    end
    if L10_1 == 0 then
      L12_1 = LuaGlobalEvents
      L12_1 = L12_1.evtServerShowTip
      L13_1 = L12_1
      L12_1 = L12_1.Invoke
      L14_1 = ServerTipCode
      L14_1 = L14_1.StoreBoxNotFound
      L12_1(L13_1, L14_1)
      L12_1 = _UPVALUE1_
      L13_1 = "StoreServer:GetStoreBoxInfosByItemIDs"
      L12_1(L13_1)
      return
    end
    L12_1 = table
    L12_1 = L12_1.insert
    L13_1 = L4_1
    L14_1 = L10_1
    L12_1(L13_1, L14_1)
  end
  L5_1 = {}
  L6_1 = {}
  L7_1 = ipairs
  L8_1 = L4_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = A0_1._lotteryPoolId2BoxInfos
    L12_1 = L12_1[L11_1]
    if L12_1 then
      L12_1 = table
      L12_1 = L12_1.insert
      L13_1 = L6_1
      L14_1 = A0_1._lotteryPoolId2BoxInfos
      L14_1 = L14_1[L11_1]
      L12_1(L13_1, L14_1)
    else
      L12_1 = table
      L12_1 = L12_1.insert
      L13_1 = L5_1
      L14_1 = L11_1
      L12_1(L13_1, L14_1)
    end
  end
  L7_1 = #L5_1
  if L7_1 == 0 then
    if A2_1 then
      L7_1 = A2_1
      L8_1 = L6_1
      L7_1(L8_1)
    end
    return
  end

  function L7_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = pairs
      L2_2 = A0_2.open_lottery_records
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = A0_1.lottery_records
        L7_2 = L5_2.lottery_id
        L6_2 = L6_2[L7_2]
        if L6_2 == nil then
          L6_2 = A0_1.lottery_records
          L7_2 = L5_2.lottery_id
          L8_2 = {}
          L6_2[L7_2] = L8_2
        end
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A0_1.lottery_records
        L8_2 = L5_2.lottery_id
        L7_2 = L7_2[L8_2]
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
      end
      L1_2 = A0_1._lotteryPoolId2BoxInfos
      if L1_2 == nil then
        L1_2 = {}
        A0_1._lotteryPoolId2BoxInfos = L1_2
      end
      L1_2 = pairs
      L2_2 = A0_2.info_list
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = A0_1._lotteryPoolId2BoxInfos
        L7_2 = L5_2.box_id
        L6_2[L7_2] = L5_2
      end
      L1_2 = ipairs
      L2_2 = _UPVALUE2_
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = _UPVALUE3_
        L8_2 = A0_1._lotteryPoolId2BoxInfos
        L8_2 = L8_2[L5_2]
        L6_2(L7_2, L8_2)
      end
      L1_2 = _UPVALUE4_
      if L1_2 then
        L1_2 = _UPVALUE4_
        L2_2 = _UPVALUE3_
        L1_2(L2_2)
      end
    else
      L1_2 = _UPVALUE5_
      L2_2 = "[StoreServer] fOnCSGetBoxInfoRes res.result:"
      L3_2 = tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L3_1.id_list = L5_1
  L3_1.source = 1
  L9_1 = L3_1
  L8_1 = L3_1.Request
  L10_1 = L7_1
  L11_1 = {}
  L11_1.bEnableHighFrequency = true
  L8_1(L9_1, L10_1, L11_1)
end

-- Original source =?, lines 3346-3429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreBoxItemWithCallback]
StoreServer.GetStoreBoxItemWithCallback = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L5_1 = pb
  L5_1 = L5_1.CSGetBoxInfoReq
  L6_1 = L5_1
  L5_1 = L5_1.New
  L5_1 = L5_1(L6_1)
  L6_1 = 0
  L7_1 = _UPVALUE1_.GetItemConfigById
  L8_1 = A1_1
  L7_1 = L7_1(L8_1)
  if L7_1 then
    L8_1 = L7_1.ConnectedPool
    L6_1 = L8_1 or L6_1
    if not L8_1 then
      L6_1 = 0
    end
  end
  if A4_1 == true then
    L6_1 = A1_1
  end
  if L6_1 == 0 then
    L8_1 = Server
    L8_1 = L8_1.SDKInfoServer
    L9_1 = L8_1
    L8_1 = L8_1.GetShouldBlockBrazilLootBox
    L8_1 = L8_1(L9_1)
    if not L8_1 then
      L8_1 = LuaGlobalEvents
      L8_1 = L8_1.evtServerShowTip
      L9_1 = L8_1
      L8_1 = L8_1.Invoke
      L10_1 = ServerTipCode
      L10_1 = L10_1.StoreBoxNotFound
      L8_1(L9_1, L10_1)
      L8_1 = _UPVALUE2_
      L9_1 = "[StoreServer] GetStoreBoxItemWithCallback"
      L8_1(L9_1)
      return
    end
  end
  L8_1 = A0_1._lotteryPoolId2BoxInfos
  L8_1 = L8_1[L6_1]
  if L8_1 then
    if A2_1 then
      L8_1 = A2_1
      L9_1 = A0_1._lotteryPoolId2BoxInfos
      L9_1 = L9_1[L6_1]
      L10_1 = A1_1
      L8_1(L9_1, L10_1)
    end
    return
  end

  function L8_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.lottery_records
      L2_2 = _UPVALUE1_
      L3_2 = {}
      L1_2[L2_2] = L3_2
      L1_2 = pairs
      L2_2 = A0_2.open_lottery_records
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = A0_1.lottery_records
        L7_2 = L5_2.lottery_id
        L6_2 = L6_2[L7_2]
        if L6_2 == nil then
          L6_2 = A0_1.lottery_records
          L7_2 = L5_2.lottery_id
          L8_2 = {}
          L6_2[L7_2] = L8_2
        end
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A0_1.lottery_records
        L8_2 = L5_2.lottery_id
        L7_2 = L7_2[L8_2]
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
      end
      L1_2 = pairs
      L2_2 = A0_2.info_list
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = A0_1._lotteryPoolId2BoxInfos
        L7_2 = L5_2.box_id
        L6_2[L7_2] = L5_2
      end
      L1_2 = _UPVALUE3_
      if L1_2 ~= false then
        L1_2 = A0_1.Events
        L1_2 = L1_2.evtStoreReddotChanged
        L2_2 = L1_2
        L1_2 = L1_2.Invoke
        L1_2(L2_2)
      end
      L1_2 = _UPVALUE4_
      if L1_2 then
        L1_2 = _UPVALUE4_
        L2_2 = A0_1._lotteryPoolId2BoxInfos
        L3_2 = _UPVALUE1_
        L2_2 = L2_2[L3_2]
        L3_2 = _UPVALUE5_
        L1_2(L2_2, L3_2)
      end
    else
      L1_2 = _UPVALUE4_
      if L1_2 then
        L1_2 = _UPVALUE4_
        L2_2 = nil
        L3_2 = _UPVALUE5_
        L1_2(L2_2, L3_2)
      end
      L1_2 = _UPVALUE6_
      L2_2 = "[jobsjunlin][StoreServer] fOnCSGetBoxInfoRes res fail. boxId"
      L3_2 = _UPVALUE1_
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L9_1 = {}
  L10_1 = L6_1
  L9_1[1] = L10_1
  L5_1.id_list = L9_1
  L5_1.source = 1
  L10_1 = L5_1
  L9_1 = L5_1.Request
  L11_1 = L8_1
  L12_1 = {}
  L12_1.bEnableHighFrequency = true
  L9_1(L10_1, L11_1, L12_1)
end

-- Original source =?, lines 3433-3518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStoreBoxMultiItemsWithCallback]
StoreServer.GetStoreBoxMultiItemsWithCallback = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L3_1 = {}
  L4_1 = nil
  L5_1 = {}
  L6_1 = nil
  L7_1 = ipairs
  L8_1 = A1_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = _UPVALUE1_.GetItemConfigById
    L13_1 = L11_1
    L12_1 = L12_1(L13_1)
    L4_1 = L12_1
    if L4_1 then
      L12_1 = L4_1.ConnectedPool
      L6_1 = L12_1 or L6_1
      if not L12_1 then
        L6_1 = 0
      end
      L12_1 = A0_1._lotteryPoolId2BoxInfos
      L12_1 = L12_1[L6_1]
      if L12_1 then
        L12_1 = table
        L12_1 = L12_1.insert
        L13_1 = L5_1
        L14_1 = L6_1
        L12_1(L13_1, L14_1)
      end
      L12_1 = table
      L12_1 = L12_1.insert
      L13_1 = L3_1
      L14_1 = L6_1
      L12_1(L13_1, L14_1)
    end
  end
  L7_1 = #L3_1
  if L7_1 == 0 then
    L7_1 = Server
    L7_1 = L7_1.SDKInfoServer
    L8_1 = L7_1
    L7_1 = L7_1.GetShouldBlockBrazilLootBox
    L7_1 = L7_1(L8_1)
    if not L7_1 then
      L7_1 = LuaGlobalEvents
      L7_1 = L7_1.evtServerShowTip
      L8_1 = L7_1
      L7_1 = L7_1.Invoke
      L9_1 = ServerTipCode
      L9_1 = L9_1.StoreBoxNotFound
      L7_1(L8_1, L9_1)
      L7_1 = _UPVALUE2_
      L8_1 = "StoreServer:GetStoreBoxMultiItemsWithCallback"
      L7_1(L8_1)
      return
    end
  end

  function L7_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
    L1_2 = {}
    L2_2 = nil
    L3_2 = {}
    L4_2 = ipairs
    L5_2 = A0_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_1._lotteryPoolId2BoxInfos
      L2_2 = L9_2[L8_2]
      if L2_2 then
        if L7_2 == 1 then
          L9_2 = {}
          L1_2.group_list = L9_2
          L9_2 = L1_2.group_list
          L10_2 = {}
          L9_2[1] = L10_2
          L9_2 = deepcopy
          L10_2 = L1_2.group_list
          L10_2 = L10_2[1]
          L11_2 = L2_2.group_list
          L11_2 = L11_2[1]
          L9_2(L10_2, L11_2)
          L9_2 = L1_2.group_list
          L9_2 = L9_2[1]
          L10_2 = {}
          L9_2.prop_list = L10_2
        end
        L9_2 = nil
        L10_2 = ipairs
        L11_2 = L2_2.group_list
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          L15_2 = ipairs
          L16_2 = L14_2.prop_list
          L15_2, L16_2, L17_2 = L15_2(L16_2)
          for L18_2, L19_2 in L15_2, L16_2, L17_2 do
            L20_2 = _UPVALUE2_.GetMainTypeById
            L21_2 = L19_2.prop_id
            L20_2 = L20_2(L21_2)
            L9_2 = L20_2
            L20_2 = L19_2.prop_id
            L20_2 = L3_2[L20_2]
            if L20_2 then
              L20_2 = EItemType
              L20_2 = L20_2.Token
              if L9_2 ~= L20_2 then
                goto lbl_59
              end
            end
            L20_2 = L19_2.prop_id
            L3_2[L20_2] = true
            L20_2 = table
            L20_2 = L20_2.insert
            L21_2 = L1_2.group_list
            L21_2 = L21_2[1]
            L21_2 = L21_2.prop_list
            L22_2 = L19_2
            L20_2(L21_2, L22_2)
            ::lbl_59::
          end
        end
      end
    end
    return L1_2
  end

  L8_1 = #L5_1
  L9_1 = #L3_1
  if L8_1 == L9_1 then
    if A2_1 then
      L8_1 = A2_1
      L9_1 = L7_1
      L10_1 = L3_1
      L9_1 = L9_1(L10_1)
      L10_1 = A1_1[1]
      L8_1(L9_1, L10_1)
    end
    return
  end
  L8_1 = pb
  L8_1 = L8_1.CSGetBoxInfoReq
  L9_1 = L8_1
  L8_1 = L8_1.New
  L8_1 = L8_1(L9_1)

  function L9_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.lottery_records
      L2_2 = _UPVALUE1_
      L3_2 = {}
      L1_2[L2_2] = L3_2
      L1_2 = pairs
      L2_2 = A0_2.open_lottery_records
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = A0_1.lottery_records
        L7_2 = L5_2.lottery_id
        L6_2 = L6_2[L7_2]
        if L6_2 == nil then
          L6_2 = A0_1.lottery_records
          L7_2 = L5_2.lottery_id
          L8_2 = {}
          L6_2[L7_2] = L8_2
        end
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A0_1.lottery_records
        L8_2 = L5_2.lottery_id
        L7_2 = L7_2[L8_2]
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
      end
      L1_2 = pairs
      L2_2 = A0_2.info_list
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = A0_1._lotteryPoolId2BoxInfos
        L7_2 = L5_2.box_id
        L6_2[L7_2] = L5_2
      end
      L1_2 = needInvokeReddot
      if L1_2 ~= false then
        L1_2 = A0_1.Events
        L1_2 = L1_2.evtStoreReddotChanged
        L2_2 = L1_2
        L1_2 = L1_2.Invoke
        L1_2(L2_2)
      end
      L1_2 = _UPVALUE3_
      if L1_2 then
        L1_2 = _UPVALUE3_
        L2_2 = _UPVALUE4_
        L3_2 = _UPVALUE5_
        L2_2 = L2_2(L3_2)
        L3_2 = _UPVALUE6_[1]
        L1_2(L2_2, L3_2)
      end
    else
      L1_2 = _UPVALUE3_
      if L1_2 then
        L1_2 = _UPVALUE3_
        L2_2 = nil
        L3_2 = _UPVALUE6_[1]
        L1_2(L2_2, L3_2)
      end
      L1_2 = _UPVALUE7_
      L2_2 = "[jobsjunlin][StoreServer] fOnCSGetBoxInfoRes res fail. boxId"
      L3_2 = _UPVALUE5_[1]
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L8_1.id_list = L3_1
  L8_1.source = 1
  L11_1 = L8_1
  L10_1 = L8_1.Request
  L12_1 = L9_1
  L13_1 = {}
  L13_1.bEnableHighFrequency = true
  L10_1(L11_1, L12_1, L13_1)
end

-- Original source =?, lines 3522-3530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryKeyInfo]
StoreServer.GetLotteryKeyInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = pairs
  L3_1 = A0_1._GameItemConfig
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.ItemID
    L8_1 = tostring
    L9_1 = A1_1
    L8_1 = L8_1(L9_1)
    if L7_1 == L8_1 then
      return L6_1
    end
  end
end

-- Original source =?, lines 3533-3535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetStaffLotteryMainUIOpened]
StoreServer.SetStaffLotteryMainUIOpened = function(A0_1, A1_1)
  local L2_1
  L2_1 = A1_1 or nil
  if not A1_1 then
    L2_1 = false
  end
  A0_1.bStaffLotteryMainUIOpened = L2_1
end

-- Original source =?, lines 3537-3539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStaffLotteryMainUIOpened]
StoreServer.GetStaffLotteryMainUIOpened = function(A0_1)
  local L1_1
  L1_1 = A0_1.bStaffLotteryMainUIOpened
  return L1_1
end

-- Original source =?, lines 3541-3561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:CheckShopNewGetConfigResChanged]
StoreServer.CheckShopNewGetConfigResChanged = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L4_1 = pairs
  L5_1 = A1_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = A0_1.DictStoreHotRecommendItems
    L10_1 = L8_1.TabId
    L9_1 = L9_1[L10_1]
    if L9_1 == nil then
      L9_1 = true
      return L9_1
    end
  end
  L4_1 = pairs
  L5_1 = A2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = A0_1.DictStoreMallGiftItems
    L10_1 = L8_1.TabId
    L9_1 = L9_1[L10_1]
    if L9_1 == nil then
      L9_1 = true
      return L9_1
    end
  end
  L4_1 = pairs
  L5_1 = A3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = A0_1.DictStoreLotteryItems
    L10_1 = L8_1.LotteryId
    L9_1 = L9_1[L10_1]
    if L9_1 == nil then
      L9_1 = true
      return L9_1
    end
  end
  L4_1 = false
  return L4_1
end

-- Original source =?, lines 3578-3619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetServerLotteryInfo]
StoreServer.GetServerLotteryInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
    L1_2 = _ENV
    L2_2 = "StoreServer:GetServerLotteryInfo fCSShopGetLotteryInfoRes"
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.lottery_pool_info
      A0_1.lotteryPoolInfoArray = L1_2
      L1_2 = {}
      A0_1.lotteryPoolInfoMap = L1_2
      L1_2 = A0_1.lotteryPoolInfoArray
      if L1_2 then
        L1_2 = _UPVALUE2_.pairs
        L2_2 = A0_1.lotteryPoolInfoArray
        L1_2, L2_2, L3_2 = L1_2(L2_2)
        for L4_2, L5_2 in L1_2, L2_2, L3_2 do
          L6_2 = L5_2.lottery_id
          if L6_2 then
            L6_2 = L5_2.lottery_id
            L7_2 = _ENV
            L8_2 = "StoreServer:GetServerLotteryInfo lotteryId = "
            L9_2 = L6_2
            L7_2(L8_2, L9_2)
            L7_2 = A0_1.DictStoreLotteryProbDistributionItems
            L8_2 = {}
            L7_2[L6_2] = L8_2
            L7_2 = _UPVALUE2_.pairs
            L8_2 = L5_2.lottery_rewards
            L7_2, L8_2, L9_2 = L7_2(L8_2)
            for L10_2, L11_2 in L7_2, L8_2, L9_2 do
              L12_2 = A0_1
              L13_2 = L12_2
              L12_2 = L12_2.GetLotteryProbDistributionClientByID
              L14_2 = L6_2
              L15_2 = L11_2.num_id
              L12_2 = L12_2(L13_2, L14_2, L15_2)
              L13_2 = A0_1.DictStoreLotteryProbDistributionItems
              L13_2 = L13_2[L6_2]
              L14_2 = L11_2.num_id
              L15_2 = _UPVALUE3_
              L16_2 = L15_2
              L15_2 = L15_2.New
              L17_2 = L11_2
              L18_2 = L12_2
              L15_2 = L15_2(L16_2, L17_2, L18_2)
              L13_2[L14_2] = L15_2
            end
            L7_2 = 1
            L8_2 = L5_2.prop_num_ids
            L8_2 = #L8_2
            L9_2 = 1
            for L10_2 = L7_2, L8_2, L9_2 do
              L11_2 = A0_1.DictStoreLotteryProbDistributionItems
              L11_2 = L11_2[L6_2]
              L12_2 = L5_2.prop_num_ids
              L12_2 = L12_2[L10_2]
              L11_2 = L11_2[L12_2]
              if L11_2 then
                L11_2 = A0_1.DictStoreLotteryProbDistributionItems
                L11_2 = L11_2[L6_2]
                L12_2 = L5_2.prop_num_ids
                L12_2 = L12_2[L10_2]
                L11_2 = L11_2[L12_2]
                L12_2 = L11_2
                L11_2 = L11_2.SetIsDrawn
                L13_2 = true
                L11_2(L12_2, L13_2)
              end
            end
            L7_2 = A0_1.DictStoreLotteryItems
            L7_2 = L7_2[L6_2]
            if L7_2 then
              L7_2 = A0_1.DictStoreLotteryItems
              L7_2 = L7_2[L6_2]
              L8_2 = L7_2
              L7_2 = L7_2.SetNextDrawCost
              L9_2 = L5_2.cost_num
              L7_2(L8_2, L9_2)
            end
          end
        end
      end
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreLotteryInfoUpdated
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2
      L1_2(L2_2, L3_2)
    end
  end

  L3_1 = _ENV
  L4_1 = "StoreServer:GetServerLotteryInfo StartReq"
  L3_1(L4_1)
  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSShopGetLotteryInfoReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 3622-3624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetStartTimeAndEndTime]
StoreServer.GetStartTimeAndEndTime = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1.DictStoreLotteryItems
  L2_1 = L2_1[A1_1]
  L2_1 = L2_1.BeginTime
  L3_1 = A0_1.DictStoreLotteryItems
  L3_1 = L3_1[A1_1]
  L3_1 = L3_1.EndTime
  return L2_1, L3_1
end

-- Original source =?, lines 3627-3644.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ReqShopSetMandelBoxUp]
StoreServer.ReqShopSetMandelBoxUp = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = Server
      L1_2 = L1_2.StoreServer
      L2_2 = L1_2
      L1_2 = L1_2.ClearBoxInfoCache
      L3_2 = _UPVALUE1_
      L1_2(L2_2, L3_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreMandelUpRewardChooseResult
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
      L1_2 = LogAnalysisTool
      L1_2 = L1_2.ShopSetMandelBoxUpUIFlow
      L2_2 = _UPVALUE1_
      L3_2 = _UPVALUE3_
      L4_2 = _UPVALUE4_
      L5_2 = _UPVALUE5_
      L1_2(L2_2, L3_2, L4_2, L5_2)
    else
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtStoreMandelUpRewardChooseResult
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
    end
  end

  L7_1 = pb
  L7_1 = L7_1.CSShopSetMandelBoxUpReq
  L8_1 = L7_1
  L7_1 = L7_1.New
  L7_1 = L7_1(L8_1)
  L7_1.box_id = A1_1
  L7_1.group_id = A2_1
  L7_1.prop_id = A3_1
  L7_1.num_id = A4_1
  L9_1 = L7_1
  L8_1 = L7_1.Request
  L10_1 = L6_1
  L8_1(L9_1, L10_1)
end

-- Original source =?, lines 3646-3648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetCurrentLotteryId]
StoreServer.GetCurrentLotteryId = function(A0_1)
  local L1_1
  L1_1 = A0_1.currentLotteryId
  return L1_1
end

-- Original source =?, lines 3650-3652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryPoolInfo]
StoreServer.GetLotteryPoolInfo = function(A0_1)
  local L1_1
  L1_1 = A0_1.lotteryPoolInfoArray
  return L1_1
end

-- Original source =?, lines 3654-3656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetDictStoreLotteryProbDistributionItems]
StoreServer.GetDictStoreLotteryProbDistributionItems = function(A0_1)
  local L1_1
  L1_1 = A0_1.DictStoreLotteryProbDistributionItems
  return L1_1
end

-- Original source =?, lines 3658-3679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetMandelIDUpReward]
StoreServer.GetMandelIDUpReward = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  if A1_1 == nil then
    L2_1 = nil
    L3_1 = nil
    return L2_1, L3_1
  end
  L2_1 = A0_1._lotteryPoolId2BoxInfos
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L3_1 = nil
    L4_1 = nil
    return L3_1, L4_1
  end
  L3_1 = pairs
  L4_1 = L2_1.group_list
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.core_flag
    if L8_1 then
      L8_1 = pairs
      L9_1 = L7_1.prop_list
      L8_1, L9_1, L10_1 = L8_1(L9_1)
      for L11_1, L12_1 in L8_1, L9_1, L10_1 do
        L13_1 = L12_1.is_chosen
        if L13_1 then
          L13_1 = L12_1.prop_id
          L14_1 = L12_1.num_id
          return L13_1, L14_1
        end
      end
    end
  end
  L3_1 = nil
  L4_1 = nil
  return L3_1, L4_1
end

-- Original source =?, lines 3681-3698.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetMandelLotteryCoreGroup]
StoreServer.GetMandelLotteryCoreGroup = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  if A1_1 == nil then
    L2_1 = nil
    return L2_1
  end
  L2_1 = A0_1._lotteryPoolId2BoxInfos
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L3_1 = nil
    return L3_1
  end
  L3_1 = pairs
  L4_1 = L2_1.group_list
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.core_flag
    if L8_1 then
      return L7_1
    end
  end
  L3_1 = nil
  return L3_1
end

-- Original source =?, lines 3700-3707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetDictStoreLotteryProbDistributionItemsByLotteryID]
StoreServer.GetDictStoreLotteryProbDistributionItemsByLotteryID = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = {}
  L3_1 = A0_1.DictStoreLotteryProbDistributionItems
  L3_1 = L3_1[A1_1]
  if L3_1 ~= nil then
    L3_1 = A0_1.DictStoreLotteryProbDistributionItems
    L2_1 = L3_1[A1_1]
  end
  return L2_1
end

-- Original source =?, lines 3709-3711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetMandelExchangeShow]
StoreServer.SetMandelExchangeShow = function(A0_1, A1_1)
  A0_1._showMandelExchange = A1_1
end

-- Original source =?, lines 3713-3715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetMandelExchangeShow]
StoreServer.GetMandelExchangeShow = function(A0_1)
  local L1_1
  L1_1 = A0_1._showMandelExchange
  return L1_1
end

-- Original source =?, lines 3718-3742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:_InternalResetDatas]
StoreServer.InternalResetDatas = function(A0_1)
  local L1_1
  A0_1.mall_gift_descs = nil
  L1_1 = {}
  A0_1.DictStoreHotRecommendItems = L1_1
  L1_1 = {}
  A0_1.DictStoreMallGiftItems = L1_1
  L1_1 = {}
  A0_1.hot_recommendation_descs = L1_1
  L1_1 = {}
  A0_1.DictStoreLotteryProbDistributionItems = L1_1
  L1_1 = {}
  A0_1.mall_gift_records = L1_1
  L1_1 = {}
  A0_1.bhd_list = L1_1
  L1_1 = {}
  A0_1.hot_recommendation_records = L1_1
  L1_1 = {}
  A0_1.DictStoreLotteryItems = L1_1
  L1_1 = {}
  A0_1.DictStoreBHDItems = L1_1
  L1_1 = {}
  A0_1.lotteryPoolInfoArray = L1_1
  L1_1 = {}
  A0_1.lottery_item_descs = L1_1
  L1_1 = {}
  A0_1.special_item_list = L1_1
  L1_1 = {}
  A0_1._lotteryPoolId2BoxInfos = L1_1
  L1_1 = {}
  A0_1.lottery_records = L1_1
  L1_1 = {}
  A0_1.ThemeConfigDatas = L1_1
  L1_1 = {}
  A0_1.bundleInfo = L1_1
  L1_1 = {}
  A0_1.collabBundleInfo = L1_1
  L1_1 = {}
  A0_1.mandelInfo = L1_1
  L1_1 = {}
  A0_1.collabMandelInfo = L1_1
  L1_1 = {}
  A0_1.skinInfo = L1_1
  L1_1 = {}
  A0_1.collabSkinInfo = L1_1
end

-- Original source =?, lines 3745-3751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ClearBoxInfoCache]
StoreServer.ClearBoxInfoCache = function(A0_1, A1_1)
  local L2_1
  if A1_1 ~= nil then
    L2_1 = A0_1._lotteryPoolId2BoxInfos
    L2_1[A1_1] = nil
  else
    L2_1 = {}
    A0_1._lotteryPoolId2BoxInfos = L2_1
  end
end

-- Original source =?, lines 3754-3768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ClearBoxInfoCacheByMandelId]
StoreServer.ClearBoxInfoCacheByMandelId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  if not A1_1 then
    return
  end
  L2_1 = nil
  L3_1 = GetItemConfigById
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = L3_1.ConnectedPool
    L2_1 = L4_1 or L2_1
    if not L4_1 then
      L2_1 = 0
    end
  end
  if L2_1 ~= nil then
    L5_1 = A0_1
    L4_1 = A0_1.ClearBoxInfoCache
    L6_1 = L2_1
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 3770-3774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:RefreshLotteryRedDotKey2LotteryID]
StoreServer.RefreshLotteryRedDotKey2LotteryID = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = pairs
  L2_1 = A0_1.DictStoreLotteryItems
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = A0_1._lotteryRedDotKey2LotteryID
    L7_1 = L5_1.LotteryId
    L6_1[L4_1] = L7_1
  end
end

-- Original source =?, lines 3776-3782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetRedDotKeyByLotteryID]
StoreServer.GetRedDotKeyByLotteryID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = pairs
  L3_1 = A0_1._lotteryRedDotKey2LotteryID
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 == A1_1 then
      return L5_1
    end
  end
end

-- Original source =?, lines 3784-3786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLotteryIDByRedDotKey]
StoreServer.GetLotteryIDByRedDotKey = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._lotteryRedDotKey2LotteryID
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 3788-3797.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsMandelUpRewardRedDot]
StoreServer.IsMandelUpRewardRedDot = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1.GetLotteryDataByLotteryID
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L4_1 = A0_1
    L3_1 = A0_1.IsMandelUpRewardRedDotByMandelID
    L5_1 = L2_1.MandelItemId
    return L3_1(L4_1, L5_1)
  else
    L3_1 = false
    return L3_1
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 3799-3829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsMandelUpRewardRedDotByMandelID]
StoreServer.IsMandelUpRewardRedDotByMandelID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = 0
  L3_1 = GetItemConfigById
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = L3_1.ConnectedPool
    L2_1 = L4_1 or L2_1
    if not L4_1 then
      L2_1 = 0
    end
  end
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.StoreServer
  L5_1 = L4_1
  L4_1 = L4_1.GetMandelLotteryCoreGroup
  L6_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = 0
  if L4_1 == nil then
    L5_1 = 0
  else
    L6_1 = _UPVALUE1_.pairs
    L7_1 = L4_1.prop_list
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    for L9_1, L10_1 in L6_1, L7_1, L8_1 do
      L5_1 = L5_1 + 1
    end
  end
  if L5_1 <= 1 then
    L6_1 = false
    return L6_1
  end
  L6_1 = 0
  L7_1 = 1
  L9_1 = A0_1
  L8_1 = A0_1.GetMandelIDUpReward
  L10_1 = L2_1
  L8_1, L9_1 = L8_1(L9_1, L10_1)
  L7_1 = L9_1
  L6_1 = L8_1
  if L6_1 == nil then
    L8_1 = true
    return L8_1
  end
  L8_1 = false
  return L8_1
end

-- Original source =?, lines 3832-3834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetBoxInfo]
StoreServer.GetBoxInfo = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._lotteryPoolId2BoxInfos
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 3836-3843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetBoxInfoByBoxID]
StoreServer.GetBoxInfoByBoxID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1._lotteryPoolId2BoxInfos
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L3_1 = _ENV
    L4_1 = "[StoreServer] GetBoxInfoByBoxID "
    L5_1 = A1_1
    L6_1 = "nil"
    L3_1(L4_1, L5_1, L6_1)
    L3_1 = nil
    return L3_1
  end
  return L2_1
end

-- Original source =?, lines 3848-3859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsPaymentFlexibilityLimitByTypeList]
StoreServer.IsPaymentFlexibilityLimitByTypeList = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = pairs
  L3_1 = A1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L8_1 = A0_1
    L7_1 = A0_1.IsPaymentFlexibilityLimitByType
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 then
      L7_1 = _UPVALUE1_
      L8_1 = "[StoreServer] IsPaymentFlexibilityLimitByTypeList type"
      L9_1 = L6_1
      L10_1 = "limit"
      L7_1(L8_1, L9_1, L10_1)
      L7_1 = true
      return L7_1
    end
  end
  L2_1 = _UPVALUE1_
  L3_1 = "[StoreServer] IsPaymentFlexibilityLimitByTypeList no limit"
  L2_1(L3_1)
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 3861-3893.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsPaymentFlexibilityLimitByType]
StoreServer.IsPaymentFlexibilityLimitByType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L3_1 = A0_1
  L2_1 = A0_1.IsPaymentFlexibilityLimit
  L2_1 = L2_1(L3_1)
  if L2_1 == false then
    L2_1 = false
    return L2_1
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetPaymentFlexibilityLimitLevel
  L2_1 = L2_1(L3_1)
  if L2_1 == nil then
    L3_1 = _ENV
    L4_1 = "[StoreServer] IsPaymentFlexibilityLimitByType level nil"
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetPaymentFlexibilityLimitLevelDTConfig
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 == nil then
    L4_1 = _ENV
    L5_1 = "[StoreServer] IsPaymentFlexibilityLimitByType config nil"
    L4_1(L5_1)
    L4_1 = false
    return L4_1
  end
  L4_1 = L3_1.LimitType
  if L4_1 == nil then
    L5_1 = _ENV
    L6_1 = "[StoreServer] IsPaymentFlexibilityLimitByType sLimitType nil"
    L5_1(L6_1)
    L5_1 = false
    return L5_1
  end
  L5_1 = _UPVALUE1_.StringUtil
  L5_1 = L5_1.StringSplit
  L6_1 = L4_1
  L7_1 = ","
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = _UPVALUE1_.pairs
  L7_1 = L5_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = _UPVALUE1_.tonumber
    L12_1 = L10_1
    L11_1 = L11_1(L12_1)
    if L11_1 == A1_1 then
      L11_1 = _ENV
      L12_1 = "[StoreServer] IsPaymentFlexibilityLimitByType limit type"
      L13_1 = L10_1
      L11_1(L12_1, L13_1)
      L11_1 = true
      return L11_1
    end
  end
  L6_1 = _ENV
  L7_1 = "[StoreServer] IsPaymentFlexibilityLimitByType no limit"
  L8_1 = A1_1
  L6_1(L7_1, L8_1)
  L6_1 = false
  return L6_1
end

-- Original source =?, lines 3896-3899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsPaymentFlexibilityLimit]
StoreServer.IsPaymentFlexibilityLimit = function(A0_1)
  local L1_1
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 3902-3909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetPaymentFlexibilityLimitLevelDTConfig]
StoreServer.GetPaymentFlexibilityLimitLevelDTConfig = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = pairs
  L3_1 = A0_1._PaymentRestrictionConfig
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.Level
    if L7_1 == A1_1 then
      return L6_1
    end
  end
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 3912-3915.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetPaymentFlexibilityLimitLevel]
StoreServer.GetPaymentFlexibilityLimitLevel = function(A0_1)
  local L1_1
  L1_1 = 3
  return L1_1
end

-- Original source =?, lines 3918-3935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetPaymentFlexibilityLimitSOLInfo]
StoreServer.GetPaymentFlexibilityLimitSOLInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = 2
  L3_1 = A0_1
  L2_1 = A0_1.GetPaymentFlexibilityLimitLevel
  L2_1 = L2_1(L3_1)
  if L2_1 == nil then
    L3_1 = _ENV
    L4_1 = "[StoreServer] GetPaymentFlexibilityLimitLogicCond level nil"
    L3_1(L4_1)
    L3_1 = 0
    L4_1 = 0
    return L3_1, L4_1
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetPaymentFlexibilityLimitLevelDTConfig
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 == nil then
    L4_1 = _ENV
    L5_1 = "[StoreServer] GetPaymentFlexibilityLimitLogicCond config nil"
    L4_1(L5_1)
    L4_1 = 0
    L5_1 = 0
    return L4_1, L5_1
  end
  L4_1 = L3_1.SOLNum
  L5_1 = L1_1
  L6_1 = L4_1
  return L5_1, L6_1
end

-- Original source =?, lines 3938-3955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetPaymentFlexibilityLimitMPInfo]
StoreServer.GetPaymentFlexibilityLimitMPInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = 3
  L3_1 = A0_1
  L2_1 = A0_1.GetPaymentFlexibilityLimitLevel
  L2_1 = L2_1(L3_1)
  if L2_1 == nil then
    L3_1 = _ENV
    L4_1 = "[StoreServer] GetPaymentFlexibilityLimitLogicCond level nil"
    L3_1(L4_1)
    L3_1 = 0
    L4_1 = 0
    return L3_1, L4_1
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetPaymentFlexibilityLimitLevelDTConfig
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 == nil then
    L4_1 = _ENV
    L5_1 = "[StoreServer] GetPaymentFlexibilityLimitLogicCond config nil"
    L4_1(L5_1)
    L4_1 = 0
    L5_1 = 0
    return L4_1, L5_1
  end
  L4_1 = L3_1.MPNum
  L5_1 = L1_1
  L6_1 = L4_1
  return L5_1, L6_1
end

-- Original source =?, lines 3959-3972.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetPaymentFlexibilityLimitLogicCond]
StoreServer.GetPaymentFlexibilityLimitLogicCond = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.GetPaymentFlexibilityLimitLevel
  L1_1 = L1_1(L2_1)
  if L1_1 == nil then
    L2_1 = _ENV
    L3_1 = "[StoreServer] GetPaymentFlexibilityLimitLogicCond level nil"
    L2_1(L3_1)
    L2_1 = 0
    return L2_1
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetPaymentFlexibilityLimitLevelDTConfig
  L4_1 = L1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 == nil then
    L3_1 = _ENV
    L4_1 = "[StoreServer] GetPaymentFlexibilityLimitLogicCond config nil"
    L3_1(L4_1)
    L3_1 = 0
    return L3_1
  end
  L3_1 = L2_1.CoordinatingRelationship
  return L3_1
end

-- Original source =?, lines 3975-3978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetFlagNtfFlexiblePaymentLimitRestore]
StoreServer.SetFlagNtfFlexiblePaymentLimitRestore = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  A0_1._bFlagNtfFlexiblePaymentLimitRestore = A1_1
  L2_1 = _ENV
  L3_1 = "[StoreServer] SetFlagNtfFlexiblePaymentLimitRestore flag"
  L4_1 = A0_1._bFlagNtfFlexiblePaymentLimitRestore
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3980-3983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsFlagNtfFlexiblePaymentLimitRestore]
StoreServer.IsFlagNtfFlexiblePaymentLimitRestore = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "[StoreServer] IsFlagNtfFlexiblePaymentLimitRestore flag"
  L3_1 = A0_1._bFlagNtfFlexiblePaymentLimitRestore
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._bFlagNtfFlexiblePaymentLimitRestore
  return L1_1
end

-- Original source =?, lines 3985-3998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:NotifyNtfFlexiblePaymentLimitRestore]
StoreServer.NotifyNtfFlexiblePaymentLimitRestore = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.CheckIsInFrontEnd
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.SetFlagNtfFlexiblePaymentLimitRestore
    L3_1 = true
    L1_1(L2_1, L3_1)
  else
    L1_1 = A0_1.Events
    L1_1 = L1_1.evtStoreFlexiblePaymentLimitRestoreNtf
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
    L2_1 = A0_1
    L1_1 = A0_1.SetFlagNtfFlexiblePaymentLimitRestore
    L3_1 = false
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 4000-4013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsMandelContinuousRewardBtnRedDot]
StoreServer.IsMandelContinuousRewardBtnRedDot = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = A0_1
  L2_1 = A0_1.GetBoxInfoByBoxID
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 == nil then
    L3_1 = false
    return L3_1
  end
  L3_1 = pairs
  L4_1 = L2_1.info_list
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.approve_count
    L9_1 = L2_1.last_core_reward_approve_num
    if L8_1 > L9_1 then
      L8_1 = L7_1.approve_count
      L9_1 = L2_1.core_open_count
      if L8_1 <= L9_1 then
        L8_1 = true
        return L8_1
      end
    end
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 4015-4031.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsMandelContinuousRewardBtnRedDotByLotteryID]
StoreServer.IsMandelContinuousRewardBtnRedDotByLotteryID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = A0_1.DictStoreLotteryItems
  L2_1 = L2_1[A1_1]
  if L2_1 == nil then
    L3_1 = false
    return L3_1
  end
  L3_1 = L2_1.MandelItemId
  L4_1 = 0
  L5_1 = GetItemConfigById
  L6_1 = L3_1
  L5_1 = L5_1(L6_1)
  if L5_1 == nil then
    L6_1 = false
    return L6_1
  end
  L6_1 = L5_1.ConnectedPool
  L4_1 = L6_1 or L4_1
  if not L6_1 then
    L4_1 = 0
  end
  L7_1 = A0_1
  L6_1 = A0_1.IsMandelContinuousRewardBtnRedDot
  L8_1 = L4_1
  return L6_1(L7_1, L8_1)
end

-- Original source =?, lines 4033-4099.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetReddotTree]
StoreServer.SetReddotTree = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
  L1_1 = {}
  A0_1.bundleInfo = L1_1
  L1_1 = {}
  A0_1.skinInfo = L1_1
  L1_1 = {}
  A0_1.mandelInfo = L1_1
  L1_1 = {}
  A0_1.collabMandelInfo = L1_1
  L1_1 = {}
  A0_1.collabSkinInfo = L1_1
  L1_1 = {}
  A0_1.collabBundleInfo = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.CheckIsCollaborationOn
  L1_1, L2_1 = L1_1(L2_1)
  A0_1.themeTabName = L2_1
  A0_1.themeId = L1_1
  L1_1 = 1
  L3_1 = A0_1
  L2_1 = A0_1.GetMainTabTable
  L2_1 = L2_1(L3_1)
  A0_1.mainTabTable = L2_1
  L3_1 = A0_1
  L2_1 = A0_1.GetSubTabTable
  L2_1 = L2_1(L3_1)
  A0_1.subTabTable = L2_1
  L2_1 = {}
  L3_1 = {}
  L4_1 = ipairs
  L5_1 = A0_1.mainTabTable
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.TabId
    L2_1[L9_1] = L8_1
  end
  L4_1 = ipairs
  L5_1 = A0_1.subTabTable
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.SubTabId
    L3_1[L9_1] = L8_1
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetAllBundleInfo
  L4_1, L5_1 = L4_1(L5_1)
  A0_1.collabBundleInfo = L5_1
  A0_1.bundleInfo = L4_1
  L5_1 = A0_1
  L4_1 = A0_1.GetDrawByType
  L6_1 = 3
  L4_1, L5_1 = L4_1(L5_1, L6_1)
  A0_1.collabSkinInfo = L5_1
  A0_1.skinInfo = L4_1
  L5_1 = A0_1
  L4_1 = A0_1.GetDrawByType
  L6_1 = 1
  L4_1, L5_1 = L4_1(L5_1, L6_1)
  A0_1.collabMandelInfo = L5_1
  A0_1.mandelInfo = L4_1
  L5_1 = A0_1
  L4_1 = A0_1.GetMallGiftDatas
  L4_1 = L4_1(L5_1)
  A0_1.mallGiftData = L4_1
  L4_1 = ipairs
  L5_1 = A0_1.mainTabTable
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = false
    L11_1 = A0_1
    L10_1 = A0_1.StringtoTable
    L12_1 = L8_1.SubTabList
    L10_1 = L10_1(L11_1, L12_1)
    L11_1 = ipairs
    L12_1 = L10_1
    L11_1, L12_1, L13_1 = L11_1(L12_1)
    for L14_1, L15_1 in L11_1, L12_1, L13_1 do
      L16_1 = {}
      L17_1 = EStoreTab
      L17_1 = L17_1[L15_1]
      if L17_1 ~= nil then
        L18_1 = A0_1
        L17_1 = A0_1.GetTabData
        L19_1 = EStoreTab
        L19_1 = L19_1[L15_1]
        L20_1 = L8_1.UseCollabData
        L17_1 = L17_1(L18_1, L19_1, L20_1)
        L16_1 = L17_1
      end
      L17_1 = #L16_1
      if 0 < L17_1 then
        L9_1 = true
        L17_1 = L3_1[L15_1]
        if L17_1 ~= nil then
          L17_1 = L3_1[L15_1]
          L17_1 = L17_1.IsExpanded
          if L17_1 then
            L17_1 = ipairs
            L18_1 = L16_1
            L17_1, L18_1, L19_1 = L17_1(L18_1)
            for L20_1, L21_1 in L17_1, L18_1, L19_1 do
              L23_1 = A0_1
              L22_1 = A0_1.SetReddotChildNodes
              L24_1 = L7_1
              L25_1 = L21_1.LotteryId
              L22_1(L23_1, L24_1, L25_1)
            end
        end
        else
          L17_1 = L8_1.UseCollabData
          if L17_1 then
            L17_1 = ipairs
            L18_1 = A0_1.mainTabTable
            L17_1, L18_1, L19_1 = L17_1(L18_1)
            for L20_1, L21_1 in L17_1, L18_1, L19_1 do
              L22_1 = L21_1.TabId
              if L15_1 == L22_1 then
                L23_1 = A0_1
                L22_1 = A0_1.SetReddotChildNodes
                L24_1 = L7_1
                L25_1 = 0
                L22_1(L23_1, L24_1, L25_1)
                break
              end
            end
          else
            L18_1 = A0_1
            L17_1 = A0_1.SetReddotChildNodes
            L19_1 = L7_1
            L20_1 = nil
            L17_1(L18_1, L19_1, L20_1)
          end
        end
      else
        L18_1 = A0_1
        L17_1 = A0_1.SetReddotChildNodes
        L19_1 = L7_1
        L20_1 = nil
        L17_1(L18_1, L19_1, L20_1)
      end
    end
    if L9_1 then
      L12_1 = A0_1
      L11_1 = A0_1.SetTabCntToTabId
      L13_1 = L1_1
      L14_1 = L7_1
      L11_1(L12_1, L13_1, L14_1)
      L1_1 = L1_1 + 1
    end
  end
end

-- Original source =?, lines 4101-4128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetTabData]
StoreServer.GetTabData = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = {}
  L4_1 = EStoreTab
  L4_1 = L4_1.StaffLottery
  if A1_1 == L4_1 then
    if A2_1 then
      L3_1 = A0_1.collabSkinInfo
    else
      L3_1 = A0_1.skinInfo
    end
  else
    L4_1 = EStoreTab
    L4_1 = L4_1.HotRecommendation
    if A1_1 == L4_1 then
      if A2_1 then
        L3_1 = A0_1.collabBundleInfo
      else
        L3_1 = A0_1.bundleInfo
      end
    else
      L4_1 = EStoreTab
      L4_1 = L4_1.MandelLottery
      if A1_1 == L4_1 then
        if A2_1 then
          L3_1 = A0_1.collabMandelInfo
        else
          L3_1 = A0_1.mandelInfo
        end
      else
        L4_1 = EStoreTab
        L4_1 = L4_1.WeaponSkinSales
        if A1_1 == L4_1 then
          L3_1 = A0_1.mallGiftData
        else
          L4_1 = EStoreTab
          L4_1 = L4_1.LuckyNest
          if A1_1 == L4_1 then
            L4_1 = Server
            L4_1 = L4_1.StoreServer
            L5_1 = L4_1
            L4_1 = L4_1.CheckIsLuckyNestOn
            L4_1 = L4_1(L5_1)
            L3_1 = L4_1
          end
        end
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 4130-4182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsHaved]
StoreServer.IsHaved = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = Server
  L2_1 = L2_1.CollectionServer
  L3_1 = L2_1
  L2_1 = L2_1.IsRightsProp
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = Server
  L2_1 = L2_1.CollectionServer
  L3_1 = L2_1
  L2_1 = L2_1.IsOwnedWeaponSkin
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = true
    return L2_1
  end
  L2_1 = Server
  L2_1 = L2_1.CollectionServer
  L3_1 = L2_1
  L2_1 = L2_1.IsOwnedMeleeSkin
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = true
    return L2_1
  end
  L2_1 = Server
  L2_1 = L2_1.RoleInfoServer
  L3_1 = L2_1
  L2_1 = L2_1.GetAvatarTbl
  L2_1 = L2_1(L3_1)
  L3_1 = ipairs
  L4_1 = L2_1 or L4_1
  if not L2_1 then
    L4_1 = {}
  end
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.Islock
    if L8_1 then
      L8_1 = L7_1.AvatarID
      if L8_1 == A1_1 then
        L8_1 = true
        return L8_1
      end
    end
  end
  L3_1 = Server
  L3_1 = L3_1.RoleInfoServer
  L4_1 = L3_1
  L3_1 = L3_1.GetMilitaryTbl
  L3_1 = L3_1(L4_1)
  L4_1 = ipairs
  L5_1 = L3_1 or L5_1
  if not L3_1 then
    L5_1 = {}
  end
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.Islock
    if L9_1 then
      L9_1 = L8_1.AvatarID
      if L9_1 == A1_1 then
        L9_1 = true
        return L9_1
      end
    end
  end
  L4_1 = Server
  L4_1 = L4_1.HeroServer
  L5_1 = L4_1
  L4_1 = L4_1.GetHeroData
  L4_1 = L4_1(L5_1)
  L5_1 = pairs
  L6_1 = L4_1 or L6_1
  if not L4_1 then
    L6_1 = {}
  end
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    if L9_1 then
      L10_1 = L9_1.hero_id
      if L10_1 then
        L10_1 = Server
        L10_1 = L10_1.HeroServer
        L11_1 = L10_1
        L10_1 = L10_1.IsAccessoryUnlocked
        L12_1 = tostring
        L13_1 = L9_1.hero_id
        L12_1 = L12_1(L13_1)
        L13_1 = A1_1
        L10_1 = L10_1(L11_1, L12_1, L13_1)
        if L10_1 then
          L10_1 = true
          return L10_1
        end
      end
    end
  end
  L5_1 = Server
  L5_1 = L5_1.CollectionServer
  L6_1 = L5_1
  L5_1 = L5_1.IsOwnedHanging
  L7_1 = A1_1
  L5_1 = L5_1(L6_1, L7_1)
  if L5_1 then
    L5_1 = true
    return L5_1
  end
  L5_1 = Server
  L5_1 = L5_1.HeroServer
  L6_1 = L5_1
  L5_1 = L5_1.IsHeroFashionUnlocked
  L7_1 = A1_1
  L5_1 = L5_1(L6_1, L7_1)
  if L5_1 then
    L5_1 = true
    return L5_1
  end
  L5_1 = _UPVALUE1_.CheckIsVehicleSkin
  L6_1 = A1_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L5_1 = Server
    L5_1 = L5_1.CollectionServer
    L6_1 = L5_1
    L5_1 = L5_1.GetCollectionItemById
    L7_1 = A1_1
    L8_1 = 0
    L5_1 = L5_1(L6_1, L7_1, L8_1)
    if L5_1 ~= nil then
      L5_1 = true
      return L5_1
    end
  end
  L5_1 = false
  return L5_1
end

-- Original source =?, lines 4184-4225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetToPayMoney]
StoreServer.GetToPayMoney = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L4_1 = 0
  L5_1 = 0
  L6_1 = 0
  L7_1 = Module
  L7_1 = L7_1.Currency
  L8_1 = L7_1
  L7_1 = L7_1.GetNumByItemId
  L9_1 = A1_1
  L7_1 = L7_1(L8_1, L9_1)
  L8_1 = Module
  L8_1 = L8_1.Currency
  L9_1 = L8_1
  L8_1 = L8_1.GetNumByItemId
  L10_1 = A2_1
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = _UPVALUE1_.GetConsumerCouponNum
  L9_1 = L9_1()
  L10_1 = Module
  L10_1 = L10_1.Store
  L10_1 = L10_1.Config
  if L9_1 <= 0 then
    if A3_1 <= L7_1 then
      L5_1 = A3_1
    elseif A1_1 ~= A2_1 then
      L11_1 = L7_1 + L8_1
      if A3_1 <= L11_1 then
        L5_1 = L7_1
        L6_1 = A3_1 - L7_1
      end
    end
  elseif A3_1 <= L9_1 then
    L4_1 = A3_1
  else
    L11_1 = L9_1 + L7_1
    if A3_1 <= L11_1 then
      L4_1 = L9_1
      L5_1 = A3_1 - L9_1
    elseif A1_1 ~= A2_1 then
      L11_1 = L9_1 + L7_1
      L11_1 = L11_1 + L8_1
      if A3_1 <= L11_1 then
        L4_1 = L9_1
        L5_1 = L7_1
        L11_1 = A3_1 - L9_1
        L6_1 = L11_1 - L7_1
      end
    end
  end
  L11_1 = L4_1
  L12_1 = L5_1
  L13_1 = L6_1
  return L11_1, L12_1, L13_1
end

-- Original source =?, lines 4227-4238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ReqShopGetMandelOpenedReward]
StoreServer.ReqShopGetMandelOpenedReward = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2(L2_2)
    else
      L1_2 = _ENV
      L2_2 = "[StoreServer] CSShopGetMandelOpenedRewardReq res error"
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
    end
  end

  L4_1 = _UPVALUE1_.pb
  L4_1 = L4_1.CSShopGetMandelOpenedRewardReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.box_id = A1_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 4241-4259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SendSaveLuckNestCombinationReq]
StoreServer.SendSaveLuckNestCombinationReq = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _ENV
    L2_2 = "[StoreServer] LuckNest res.result:"
    L3_2 = _UPVALUE1_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.LuckNestRandomData
      L2_2 = _UPVALUE3_
      L1_2.nest = L2_2
      L1_2 = A0_1.LuckNestRandomData
      L2_2 = _UPVALUE4_
      L1_2.egg = L2_2
    else
      L1_2 = _UPVALUE5_
      L2_2 = "[StoreServer] fOnLuckNestRes res.result:"
      L3_2 = _UPVALUE1_.tostring
      L4_2 = A0_2.result
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L1_2(L2_2)
    end
  end

  L4_1 = _UPVALUE1_.pb
  L4_1 = L4_1.CSShopSaveNestCombinationReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  if A1_1 then
    L4_1.nest = A1_1
  end
  if A2_1 then
    L4_1.egg = A2_1
  end
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 4261-4263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetLuckNestRandomData]
StoreServer.GetLuckNestRandomData = function(A0_1)
  local L1_1
  L1_1 = A0_1.LuckNestRandomData
  return L1_1
end

-- Original source =?, lines 4302-4331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:ReRegisterTimer]
StoreServer.ReRegisterTimer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = Facade
  L1_1 = L1_1.ClockManager
  L2_1 = L1_1
  L1_1 = L1_1.GetServerTimestamp
  L1_1 = L1_1(L2_1)
  L2_1 = TimeUtil
  L2_1 = L2_1.GetNextLocalMidnightUTCUsingClockManager
  L2_1 = L2_1()
  L3_1 = L2_1 - L1_1
  L4_1 = _UPVALUE1_
  L5_1 = "StoreServer:ReRegisterTimer , nowTimestamp, midnight_timestamp:"
  L6_1 = L1_1
  L7_1 = L2_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = Server
  L4_1 = L4_1.StoreServer
  L5_1 = L4_1
  L4_1 = L4_1.GetLastGetDataAndMidNightTime
  L4_1, L5_1 = L4_1(L5_1)
  L6_1 = _UPVALUE1_
  L7_1 = "StoreServer:ReRegisterTimer , lastGetDataTime, lastGetDataMidnightTime:"
  L8_1 = L4_1
  L9_1 = L5_1
  L6_1(L7_1, L8_1, L9_1)
  L6_1 = L5_1 + 2
  if L1_1 >= L6_1 then
    L6_1 = L5_1 - L4_1
    if 3600 <= L6_1 then
      L6_1 = _UPVALUE1_
      L7_1 = "StoreServer:ReRegisterTimer fenzhi one, lastGetDataMidnightTime, lastGetDataTime:"
      L8_1 = L5_1
      L9_1 = L4_1
      L6_1(L7_1, L8_1, L9_1)
      L6_1 = Server
      L6_1 = L6_1.StoreServer
      L7_1 = L6_1
      L6_1 = L6_1.FetchServerData
      L8_1 = true
      L6_1(L7_1, L8_1)
    end
  else
    L6_1 = L5_1 - L4_1
    if 3600 <= L6_1 then
      L6_1 = Timer
      L6_1 = L6_1.DelayCall
      L7_1 = L3_1 + 1
      
      function L8_1()
        local L0_2, L1_2, L2_2, L3_2
        L0_2 = _UPVALUE0_
        L1_2 = "StoreServer:ReRegisterTimer fenzhi two, lastGetDataMidnightTime, lastGetDataTime:"
        L2_2 = _UPVALUE1_
        L3_2 = _UPVALUE2_
        L0_2(L1_2, L2_2, L3_2)
        L0_2 = Server
        L0_2 = L0_2.StoreServer
        L1_2 = L0_2
        L0_2 = L0_2.FetchServerData
        L2_2 = true
        L0_2(L1_2, L2_2)
      end
      
      L6_1(L7_1, L8_1)
    end
  end
end

-- Original source =?, lines 4333-4366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetAlphaCardBundle]
StoreServer.SetAlphaCardBundle = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L1_1 = A0_1.AlphaCardBundle
  if L1_1 then
    return
  end
  L1_1 = {}
  A0_1.AlphaCardBundle = L1_1
  L1_1 = {}
  A0_1.AlphaCardSoundList = L1_1
  L1_1 = ipairs
  L2_1 = A0_1._AlphaCardBundle
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = A0_1.AlphaCardBundle
    L7_1 = L5_1.TabId
    L8_1 = _UPVALUE1_
    L9_1 = L8_1
    L8_1 = L8_1.New
    L10_1 = L5_1
    L11_1 = L5_1
    L8_1 = L8_1(L9_1, L10_1, L11_1)
    L6_1[L7_1] = L8_1
    L6_1 = {}
    L7_1 = string
    L7_1 = L7_1.gmatch
    L8_1 = L5_1.BundleItem
    L9_1 = "{([^{}]*)}"
    L7_1, L8_1, L9_1 = L7_1(L8_1, L9_1)
    for L10_1 in L7_1, L8_1, L9_1 do
      L11_1 = string
      L11_1 = L11_1.match
      L12_1 = L10_1
      L13_1 = "^([%d%-]+)"
      L11_1 = L11_1(L12_1, L13_1)
      if L11_1 then
        L12_1 = nil
        L13_1 = nil
        L14_1 = string
        L14_1 = L14_1.gmatch
        L15_1 = L11_1
        L16_1 = "(%d+)"
        L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1)
        for L17_1 in L14_1, L15_1, L16_1 do
          L18_1 = tonumber
          L19_1 = L17_1
          L18_1 = L18_1(L19_1)
          if not L12_1 then
            L12_1 = L18_1
            L19_1 = table
            L19_1 = L19_1.insert
            L20_1 = L6_1
            L21_1 = L18_1
            L19_1(L20_1, L21_1)
          else
            if not L13_1 then
              L19_1 = {}
              L13_1 = L19_1
              L19_1 = A0_1.AlphaCardSoundList
              L19_1[L12_1] = L13_1
            end
            L19_1 = table
            L19_1 = L19_1.insert
            L20_1 = L13_1
            L21_1 = L18_1
            L19_1(L20_1, L21_1)
          end
        end
      end
    end
    L7_1 = A0_1.AlphaCardBundle
    L8_1 = L5_1.TabId
    L7_1 = L7_1[L8_1]
    L7_1.BundleItems = L6_1
  end
end

-- Original source =?, lines 4368-4370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetAlphaCardBundle]
StoreServer.GetAlphaCardBundle = function(A0_1)
  local L1_1
  L1_1 = A0_1.AlphaCardBundle
  return L1_1
end

-- Original source =?, lines 4372-4377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetAlphaCardSoundList]
StoreServer.GetAlphaCardSoundList = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1.AlphaCardSoundList
  if not L2_1 then
    L2_1 = A0_1.AlphaCardSoundList
    L2_1 = L2_1[A1_1]
    if not L2_1 then
      L2_1 = nil
      return L2_1
    end
  end
  L2_1 = A0_1.AlphaCardSoundList
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 4379-4388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsBundleItem]
StoreServer.IsBundleItem = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = pairs
  L3_1 = A0_1.AlphaCardBundle
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = ipairs
    L8_1 = L6_1.BundleItems
    L7_1, L8_1, L9_1 = L7_1(L8_1)
    for L10_1, L11_1 in L7_1, L8_1, L9_1 do
      if L11_1 == A1_1 then
        L12_1 = true
        L13_1 = L6_1
        return L12_1, L13_1
      end
    end
  end
  L2_1 = false
  L3_1 = nil
  return L2_1, L3_1
end

-- Original source =?, lines 4390-4400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetAlphaCardFilter]
StoreServer.SetAlphaCardFilter = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = A0_1.AlphaCardFilter
  if L2_1 or A1_1 == nil then
    return
  end
  L2_1 = {}
  A0_1.AlphaCardFilter = L2_1
  L2_1 = ipairs
  L3_1 = A1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = A0_1.AlphaCardFilter
    L9_1 = L6_1.group_filters
    L7_1(L8_1, L9_1)
  end
end

-- Original source =?, lines 4402-4411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:IsAlphaCardFilter]
StoreServer.IsAlphaCardFilter = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = A0_1.AlphaCardFilter
  if L3_1 then
    L3_1 = ipairs
    L4_1 = A0_1.AlphaCardFilter
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = L7_1[1]
      if L8_1 then
        L8_1 = L7_1[1]
        L8_1 = L8_1.num
        if L8_1 == A1_1 then
          L8_1 = L7_1[1]
          L8_1 = L8_1.id
          if L8_1 == A2_1 then
            L8_1 = true
            L9_1 = L6_1
            return L8_1, L9_1
          end
        end
      end
    end
  end
  L3_1 = false
  L4_1 = 0
  return L3_1, L4_1
end

-- Original source =?, lines 4413-4423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:SetAlphaCardPropList]
StoreServer.SetAlphaCardPropList = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = A0_1.AlphaCardPropList
  if L2_1 or A1_1 == nil then
    return
  end
  L2_1 = {}
  A0_1.AlphaCardPropList = L2_1
  L2_1 = ipairs
  L3_1 = A1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = A0_1.AlphaCardPropList
    L9_1 = L6_1.items
    L7_1(L8_1, L9_1)
  end
end

-- Original source =?, lines 4425-4436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetAlphaCardRandomPropId]
StoreServer.GetAlphaCardRandomPropId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1.AlphaCardPropList
  if L2_1 then
    L2_1 = A0_1.AlphaCardPropList
    L2_1 = L2_1[A1_1]
    if L2_1 then
      L2_1 = A0_1.AlphaCardPropList
      L2_1 = L2_1[A1_1]
      L3_1 = #L2_1
      if 0 < L3_1 then
        L4_1 = math
        L4_1 = L4_1.random
        L5_1 = 1
        L6_1 = L3_1
        L4_1 = L4_1(L5_1, L6_1)
        L5_1 = L2_1[L4_1]
        L5_1 = L5_1.id
        return L5_1
      end
    end
  end
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 4439-4441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetAlphaCardFillerKey]
StoreServer.GetAlphaCardFillerKey = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = tostring
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  L4_1 = "_"
  L5_1 = tostring
  L6_1 = A2_1
  L5_1 = L5_1(L6_1)
  L3_1 = L3_1 .. L4_1 .. L5_1
  return L3_1
end

-- Original source =?, lines 4446-4464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:BuildAlphaCardFillerMap]
StoreServer.BuildAlphaCardFillerMap = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = {}
  if A1_1 ~= nil then
    L3_1 = #A1_1
    if 0 < L3_1 then
      L2_1.__hasPropList = true
      L3_1 = ipairs
      L4_1 = A1_1
      L3_1, L4_1, L5_1 = L3_1(L4_1)
      for L6_1, L7_1 in L3_1, L4_1, L5_1 do
        L8_1 = L7_1.filler_group
        if L8_1 ~= nil then
          L8_1 = L7_1.filler_group
          if L8_1 ~= 0 then
            L8_1 = L7_1.prop_info
            if not L8_1 then
              L8_1 = {}
            end
            L9_1 = L8_1.id
            if not L9_1 then
              L9_1 = L7_1.prop_id
            end
            L10_1 = L8_1.num
            if not L10_1 then
              L10_1 = L7_1.num
            end
            L12_1 = A0_1
            L11_1 = A0_1.GetAlphaCardFillerKey
            L13_1 = L9_1
            L14_1 = L10_1
            L11_1 = L11_1(L12_1, L13_1, L14_1)
            L12_1 = L2_1[L11_1]
            if L12_1 == nil then
              L12_1 = {}
              L2_1[L11_1] = L12_1
            end
            L12_1 = table
            L12_1 = L12_1.insert
            L13_1 = L2_1[L11_1]
            L14_1 = L7_1.filler_group
            L12_1(L13_1, L14_1)
          end
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 4468-4478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:PopAlphaCardFillerGroup]
StoreServer.PopAlphaCardFillerGroup = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  if A1_1 == nil then
    L4_1 = nil
    return L4_1
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetAlphaCardFillerKey
  L6_1 = A2_1
  L7_1 = A3_1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = A1_1[L4_1]
  if L5_1 ~= nil then
    L6_1 = #L5_1
    if 0 < L6_1 then
      L6_1 = table
      L6_1 = L6_1.remove
      L7_1 = L5_1
      L8_1 = 1
      return L6_1(L7_1, L8_1)
    end
  end
  L6_1 = nil
  return L6_1
end

-- Original source =?, lines 4481-4491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:GetAlphaCardGroupIndexByGroupId]
StoreServer.GetAlphaCardGroupIndexByGroupId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  if A1_1 ~= nil then
    L2_1 = A0_1.AlphaCardPropList
    if L2_1 ~= nil then
      goto lbl_8
    end
  end
  L2_1 = nil
  do return L2_1 end
  ::lbl_8::
  L2_1 = ipairs
  L3_1 = A0_1.AlphaCardPropList
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 then
      L7_1 = L6_1[1]
      if L7_1 then
        L7_1 = L6_1[1]
        L7_1 = L7_1.group_id
        if L7_1 == A1_1 then
          return L5_1
        end
      end
    end
  end
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 4493-4495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OpenAlphaCard]
StoreServer.OpenAlphaCard = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.AsyncShowUI
  L3_1 = UIName2ID
  L3_1 = L3_1.AlphaCard
  L4_1 = nil
  L5_1 = nil
  L6_1 = nil
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 4497-4499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OpenAlphaCardScene]
StoreServer.OpenAlphaCardScene = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.AsyncShowUI
  L3_1 = UIName2ID
  L3_1 = L3_1.AlphaCardRewardSceneView
  L4_1 = nil
  L5_1 = nil
  L6_1 = nil
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 4501-4503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.StoreServer][string:OpenAlphaCardPreview]
StoreServer.OpenAlphaCardPreview = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Module
  L1_1 = L1_1.Store
  L1_1 = L1_1.OpenStorePrizeOverviewPanel
  L2_1 = nil
  L3_1 = nil
  L4_1 = 166001
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

return StoreServer
