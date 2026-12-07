-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic
-- Debug sources: @ReddotTrieEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotTrieEventLogic = {}

-- Original source @ReddotTrieEventLogic.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:Init]
ReddotTrieEventLogic.Init = function()
  ReddotTrieEventLogic._AddListeners()
end

-- Original source @ReddotTrieEventLogic.lua, lines 15-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_AddListeners]
ReddotTrieEventLogic.AddListeners = function()
  Server.RoleInfoServer.Events.evtRefreshRoleInfoPanel:AddListener(ReddotTrieEventLogic._UpdateGlobalReddotFlag)
  Server.RoleInfoServer.Events.evtSeasonLevelUpdate:AddListener(ReddotTrieEventLogic._UpdateGlobalReddotFlag)
  Server.RoleInfoServer.Events.evtAccountLevelUpdate:AddListener(ReddotTrieEventLogic._UpdateGlobalReddotFlag)
  Module.ReddotTrie.Config.Events.evtGlobalReddotFlagChanged:AddListener(ReddotTrieEventLogic._UpdateGlobalReddotsVisibility)
  Server.ShopServer.Events.evtUnlockNewExchangeIdListChanged:AddListener(ReddotTrieEventLogic._OnUnlockNewExchangeIdListChanged)
  Server.ActivityServer.Events.evtActivityUpdateRedDot:AddListener(ReddotTrieEventLogic._OnUpdateActivityTaskState)
  Server.QuestServer.Events.evtUpdateSeasonLevel:AddListener(ReddotTrieEventLogic._OnUpdateQuestState)
  Server.QuestServer.Events.evtUpdateQuestState:AddListener(ReddotTrieEventLogic._OnUpdateQuestState)
  Server.QuestServer.Events.evtUpdateQuestReddots:AddListener(ReddotTrieEventLogic._OnUpdateQuestState)
  Server.MailServer.Events.evtReceiveNewMail:AddListener(ReddotTrieEventLogic._OnLocalNewMailNumRefresh)
  Server.MailServer.Events.evtLocalNewMailNumRefresh:AddListener(ReddotTrieEventLogic._OnLocalNewMailNumRefresh)
  Server.CollectionServer.Events.evtCollectionRedDotUpdate:AddListener(ReddotTrieEventLogic._OnCollectionRedDotUpdate)
  Server.CollectionServer.Events.evtCollectionHallRedDotUpdate:AddListener(ReddotTrieEventLogic._OnCollectionHallRedDotUpdate)
  Server.FriendServer.Events.evtFetchRedDot:AddListener(ReddotTrieEventLogic._OnFetchFriendRedDot)
  Server.FriendServer.Events.evtFetchDynamicRedDot:AddListener(ReddotTrieEventLogic._OnFetchFriendDynamicRedDot)
  Server.FrontEndChatServer.Events.evtPrivateUnreadNumChange:AddListener(ReddotTrieEventLogic._OnChatLishChange)
  Server.FrontEndChatServer.Events.evtTeamUnreadNumChange:AddListener(ReddotTrieEventLogic._OnChatLishChange)
  Server.ChatServer.evtChatAppointChange:AddListener(ReddotTrieEventLogic._OnChatAppointChange)
  Server.RankingServer.Events.evtRankingReddotInfoUpdate:AddListener(ReddotTrieEventLogic._OnSeasonRankInfoUpdated)
  Server.RoleInfoServer.Events.evtSocialAvatarChange:AddListener(ReddotTrieEventLogic._OnFetchRoleInfoRedDot)
  Server.RankingListServer.Events.evtRankingListRedDot:AddListener(ReddotTrieEventLogic._OnFetchRankingListRedDot)
  Server.BlackSiteServer.Events.evtBlackSiteProductionLineStatusChangeNotificationRedDotUpdate:AddListener(ReddotTrieEventLogic._OnBlackSiteProduceRedDotUpdate)
  Server.BlackSiteServer.Events.evtBlackSiteDeviceUnlockNotificationRedDotRefresh:AddListener(ReddotTrieEventLogic._OnBlackSiteConstructRedDotUpdate)
  Server.TournamentServer.Events.evtTournamentReddotInfoUpdate:AddListener(ReddotTrieEventLogic._OnTournamentInfoUpdate)
  Server.BattlePassServer.Events.evtBattlePassInfoUpdate:AddListener(ReddotTrieEventLogic._UpdateBattlePassInfoUpdate)
  Server.HeroServer.Events.evtHeroLineDataChanged:AddListener(ReddotTrieEventLogic._UpdateHeroLineData)
  Server.HeroServer.Events.evtOnCommerceReadStateChanged:AddListener(ReddotTrieEventLogic._UpdateHeroNewUnlockCommerceItemData)
  Server.CollectionServer.Events.evtUpdateCollectionData:AddListener(ReddotTrieEventLogic._OnPostCollectionDataChanged)
  Server.CollectionServer.Events.evtFetchCollectionData:AddListener(ReddotTrieEventLogic._OnPostCollectionDataChanged)
  Module.LiveRadio.Config.evtLiveRadioRefresh:AddListener(ReddotTrieEventLogic._OnLiveRadioDataChanged)
  Module.Gamelet.Config.evtPandoraShowRedpoint:AddListener(ReddotTrieEventLogic._OnPandoraShowRedpoint)
  Server.StoreServer.Events.evtStoreReddotChanged:AddListener(ReddotTrieEventLogic._UpdateStoreInfoUpdate)
  Server.StoreServer.Events.evtStoreOpenBoxSuccess:AddListener(ReddotTrieEventLogic._UpdateStoreInfoUpdate)
  Server.StoreServer.Events.evtStoreMandelLotteryItemBuyChange:AddListener(ReddotTrieEventLogic._UpdateStoreInfoUpdate)
  Server.CurrencyServer.Events.evtCurrencyNumChanged:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
  if Server.EsportsServer and Server.EsportsServer.Events then
    local esportsEvents = Server.EsportsServer.Events
    if esportsEvents.evtTournamentBaseInfoUpdate then
      esportsEvents.evtTournamentBaseInfoUpdate:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtTournamentRewardUpdate then
      esportsEvents.evtTournamentRewardUpdate:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtExchangeMarkedAvailableReddotUpdate then
      esportsEvents.evtExchangeMarkedAvailableReddotUpdate:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtTournamentGuessUpdate then
      esportsEvents.evtTournamentGuessUpdate:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtWatchTimeUpdate then
      esportsEvents.evtWatchTimeUpdate:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtTeamSupportChanged then
      esportsEvents.evtTeamSupportChanged:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtCurrentGuessTopicChanged then
      esportsEvents.evtCurrentGuessTopicChanged:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtGuessStageEnteredChanged then
      esportsEvents.evtGuessStageEnteredChanged:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtLobbyEntryEnteredChanged then
      esportsEvents.evtLobbyEntryEnteredChanged:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtGuessTopicSeenChanged then
      esportsEvents.evtGuessTopicSeenChanged:AddListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
  end
  Server.HeroServer.Events.evtHeroGeneralReddotDataChanged:AddListener(ReddotTrieEventLogic._OnHeroGeneralRedPointChanged)
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:AddListener(ReddotTrieEventLogic._OnModuleUnlockUpdateMysteryReddot)
  Server.ShopMysteryServer.Events.evtMysteryCDUp:AddListener(ReddotTrieEventLogic._OnMysteryShopItemsRefresh)
  Server.TipsRecordServer.events.evtTipsRecordSetDataSucceed:AddListener(ReddotTrieEventLogic._OnTipsRecordUpdateMysteryReddot)
  Server.TipsRecordServer.events.evtTipsRecordSetDataSucceed:AddListener(ReddotTrieEventLogic._OnTipsRecordUpdateMiniProgramReddot)
  Server.TipsRecordServer.events.evtTipsRecordFetchDataFinished:AddListener(ReddotTrieEventLogic._OnTipsRecordInitMiniProgramReddot)
  Server.TipsRecordServer.events.evtTipsRecordSetDataSucceed:AddListener(ReddotTrieEventLogic._OnTipsRecordUpdateVideoInspectReddot)
  Server.TipsRecordServer.events.evtTipsRecordFetchDataFinished:AddListener(ReddotTrieEventLogic._OnTipsRecordInitVideoInspectReddot)
  Server.GameModeServer.Events.evtTDMMapReddotUpdate:AddListener(ReddotTrieEventLogic._OnTDMMapReddotUpdate)
  Server.CollectionRoomServer.Events.evtIsClickedReddot:AddListener(ReddotTrieEventLogic._OnCollectionRoomReddotUpdate)
  Server.RebornGrowthLineServer.Events.evtUpdatedRebornReddot:AddListener(ReddotTrieEventLogic._OnRebornGrowthLineReddotUpdate)
  Server.ShopArenaServer.Events.evtSOLChallengeShopOpenRed:AddListener(ReddotTrieEventLogic._OnTipsRecordUpdateMysteryReddot)
  Server.VideoInspectServer.Events.evtVideoInspectReddotChanged:AddListener(ReddotTrieEventLogic._OnVideoInspectReddotChanged)
  Module.LiveRadio.Config.evtH5LiveRedDotRefresh:AddListener(ReddotTrieEventLogic._OnH5LiveRadioDataChanged)
end

-- Original source @ReddotTrieEventLogic.lua, lines 130-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_RemoveListeners]
ReddotTrieEventLogic.RemoveListeners = function()
  Server.RoleInfoServer.Events.evtRefreshRoleInfoPanel:RemoveListener(ReddotTrieEventLogic._UpdateGlobalReddotFlag)
  Server.RoleInfoServer.Events.evtSeasonLevelUpdate:RemoveListener(ReddotTrieEventLogic._UpdateGlobalReddotFlag)
  Server.RoleInfoServer.Events.evtAccountLevelUpdate:RemoveListener(ReddotTrieEventLogic._UpdateGlobalReddotFlag)
  Module.ReddotTrie.Config.Events.evtGlobalReddotFlagChanged:RemoveListener(ReddotTrieEventLogic._UpdateGlobalReddotsVisibility)
  Server.ShopServer.Events.evtUnlockNewExchangeIdListChanged:RemoveListener(ReddotTrieEventLogic._OnUnlockNewExchangeIdListChanged)
  Server.ActivityServer.Events.evtActivityUpdateRedDot:RemoveListener(ReddotTrieEventLogic._OnUpdateActivityTaskState)
  Server.QuestServer.Events.evtUpdateSeasonLevel:RemoveListener(ReddotTrieEventLogic._OnUpdateQuestState)
  Server.QuestServer.Events.evtUpdateQuestState:RemoveListener(ReddotTrieEventLogic._OnUpdateQuestState)
  Server.QuestServer.Events.evtUpdateQuestReddots:RemoveListener(ReddotTrieEventLogic._OnUpdateQuestState)
  Server.MailServer.Events.evtReceiveNewMail:RemoveListener(ReddotTrieEventLogic._OnLocalNewMailNumRefresh)
  Server.MailServer.Events.evtLocalNewMailNumRefresh:RemoveListener(ReddotTrieEventLogic._OnLocalNewMailNumRefresh)
  Server.CollectionServer.Events.evtCollectionRedDotUpdate:RemoveListener(ReddotTrieEventLogic._OnCollectionRedDotUpdate)
  Server.CollectionServer.Events.evtCollectionHallRedDotUpdate:RemoveListener(ReddotTrieEventLogic._OnCollectionHallRedDotUpdate)
  Server.FriendServer.Events.evtFetchRedDot:RemoveListener(ReddotTrieEventLogic._OnFetchFriendRedDot)
  Server.FriendServer.Events.evtFetchDynamicRedDot:RemoveListener(ReddotTrieEventLogic._OnFetchFriendDynamicRedDot)
  Server.FrontEndChatServer.Events.evtPrivateUnreadNumChange:RemoveListener(ReddotTrieEventLogic._OnChatLishChange)
  Server.FrontEndChatServer.Events.evtTeamUnreadNumChange:RemoveListener(ReddotTrieEventLogic._OnChatLishChange)
  Server.ChatServer.evtChatAppointChange:RemoveListener(ReddotTrieEventLogic._OnChatAppointChange)
  Server.RankingServer.Events.evtRankingReddotInfoUpdate:RemoveListener(ReddotTrieEventLogic._OnSeasonRankInfoUpdated)
  Server.RoleInfoServer.Events.evtSocialAvatarChange:RemoveListener(ReddotTrieEventLogic._OnFetchRoleInfoRedDot)
  Server.BlackSiteServer.Events.evtBlackSiteProductionLineStatusChangeNotificationRedDotUpdate:RemoveListener(ReddotTrieEventLogic._OnBlackSiteProduceRedDotUpdate)
  Server.BlackSiteServer.Events.evtBlackSiteDeviceUnlockNotificationRedDotRefresh:RemoveListener(ReddotTrieEventLogic._OnBlackSiteConstructRedDotUpdate)
  Server.TournamentServer.Events.evtTournamentReddotInfoUpdate:RemoveListener(ReddotTrieEventLogic._OnTournamentInfoUpdate)
  Server.BattlePassServer.Events.evtBattlePassInfoUpdate:RemoveListener(ReddotTrieEventLogic._UpdateBattlePassInfoUpdate)
  Server.HeroServer.Events.evtHeroLineDataChanged:RemoveListener(ReddotTrieEventLogic._UpdateHeroLineData)
  Server.HeroServer.Events.evtOnCommerceReadStateChanged:RemoveListener(ReddotTrieEventLogic._UpdateHeroNewUnlockCommerceItemData)
  Server.CollectionServer.Events.evtUpdateCollectionData:RemoveListener(ReddotTrieEventLogic._OnPostCollectionDataChanged)
  Server.CollectionServer.Events.evtFetchCollectionData:RemoveListener(ReddotTrieEventLogic._OnPostCollectionDataChanged)
  Module.LiveRadio.Config.evtLiveRadioRefresh:RemoveListener(ReddotTrieEventLogic._OnLiveRadioDataChanged)
  Module.Gamelet.Config.evtPandoraShowRedpoint:RemoveListener(ReddotTrieEventLogic._OnPandoraShowRedpoint)
  Server.StoreServer.Events.evtStoreDataRefresh:RemoveListener(ReddotTrieEventLogic._UpdateStoreInfoUpdate)
  Server.StoreServer.Events.evtStoreOpenBoxSuccess:RemoveListener(ReddotTrieEventLogic._UpdateStoreInfoUpdate)
  Server.StoreServer.Events.evtStoreMandelLotteryItemBuyChange:RemoveListener(ReddotTrieEventLogic._UpdateStoreInfoUpdate)
  Server.CurrencyServer.Events.evtCurrencyNumChanged:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
  if Server.EsportsServer and Server.EsportsServer.Events then
    local esportsEvents = Server.EsportsServer.Events
    if esportsEvents.evtTournamentBaseInfoUpdate then
      esportsEvents.evtTournamentBaseInfoUpdate:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtTournamentRewardUpdate then
      esportsEvents.evtTournamentRewardUpdate:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtExchangeMarkedAvailableReddotUpdate then
      esportsEvents.evtExchangeMarkedAvailableReddotUpdate:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtTournamentGuessUpdate then
      esportsEvents.evtTournamentGuessUpdate:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtWatchTimeUpdate then
      esportsEvents.evtWatchTimeUpdate:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtTeamSupportChanged then
      esportsEvents.evtTeamSupportChanged:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtCurrentGuessTopicChanged then
      esportsEvents.evtCurrentGuessTopicChanged:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtGuessStageEnteredChanged then
      esportsEvents.evtGuessStageEnteredChanged:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtLobbyEntryEnteredChanged then
      esportsEvents.evtLobbyEntryEnteredChanged:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
    if esportsEvents.evtGuessTopicSeenChanged then
      esportsEvents.evtGuessTopicSeenChanged:RemoveListener(ReddotTrieEventLogic._UpdateEsportsInfoUpdate)
    end
  end
  Server.HeroServer.Events.evtHeroGeneralReddotDataChanged:RemoveListener(ReddotTrieEventLogic._OnHeroGeneralRedPointChanged)
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:RemoveListener(ReddotTrieEventLogic._OnModuleUnlockUpdateMysteryReddot)
  Server.ShopMysteryServer.Events.evtMysteryCDUp:RemoveListener(ReddotTrieEventLogic._OnMysteryShopItemsRefresh)
  Server.TipsRecordServer.events.evtTipsRecordSetDataSucceed:RemoveListener(ReddotTrieEventLogic._OnTipsRecordUpdateMysteryReddot)
  Server.TipsRecordServer.events.evtTipsRecordSetDataSucceed:RemoveListener(ReddotTrieEventLogic._OnTipsRecordUpdateMiniProgramReddot)
  Server.TipsRecordServer.events.evtTipsRecordFetchDataFinished:RemoveListener(ReddotTrieEventLogic._OnTipsRecordInitMiniProgramReddot)
  Server.TipsRecordServer.events.evtTipsRecordSetDataSucceed:RemoveListener(ReddotTrieEventLogic._OnTipsRecordUpdateVideoInspectReddot)
  Server.TipsRecordServer.events.evtTipsRecordFetchDataFinished:RemoveListener(ReddotTrieEventLogic._OnTipsRecordInitVideoInspectReddot)
  Server.GameModeServer.Events.evtTDMMapReddotUpdate:RemoveListener(ReddotTrieEventLogic._OnTDMMapReddotUpdate)
  Server.CollectionRoomServer.Events.evtIsClickedReddot:RemoveListener(ReddotTrieEventLogic._OnCollectionRoomReddotUpdate)
  Server.RebornGrowthLineServer.Events.evtUpdatedRebornReddot:RemoveListener(ReddotTrieEventLogic._OnRebornGrowthLineReddotUpdate)
  Server.ShopArenaServer.Events.evtSOLChallengeShopOpenRed:RemoveListener(ReddotTrieEventLogic._OnTipsRecordUpdateMysteryReddot)
  Server.VideoInspectServer.Events.evtVideoInspectReddotChanged:RemoveListener(ReddotTrieEventLogic._OnVideoInspectReddotChanged)
  Module.LiveRadio.Config.evtH5LiveRedDotRefresh:RemoveListener(ReddotTrieEventLogic._OnH5LiveRadioDataChanged)
end

-- Original source @ReddotTrieEventLogic.lua, lines 251-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnVideoInspectReddotChanged]
ReddotTrieEventLogic.OnVideoInspectReddotChanged = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.VideoInspect)
  if observer then
    observer:UpdateStaticData("VideoInspectRedDot")
  end
  logwarning("[VideoInspectRedDot] [ReddotTrieEventLogic] _OnVideoInspectReddotChanged")
end

-- Original source @ReddotTrieEventLogic.lua, lines 259-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnMysteryShopItemsRefresh]
ReddotTrieEventLogic.OnMysteryShopItemsRefresh = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Shop)
  if observer ~= nil then
    observer:UpdateStaticData("DoRaffle")
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 266-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnModuleUnlockUpdateMysteryReddot]
ReddotTrieEventLogic.OnModuleUnlockUpdateMysteryReddot = function(moduleId)
  if moduleId == SwitchModuleID.ModuleMallResearchStore then
    local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Shop)
    if observer ~= nil then
      observer:UpdateStaticData("DoRaffle")
    end
  elseif moduleId == SwitchSystemID.SwitchSystemVideoInspect then
    ReddotTrieEventLogic._OnVideoInspectReddotChanged()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 277-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnTipsRecordUpdateMysteryReddot]
ReddotTrieEventLogic.OnTipsRecordUpdateMysteryReddot = function(key)
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Shop)
  if observer == nil then
    return
  end
  if key == Server.TipsRecordServer.keys.ShopMysteryRaffleHintShownMap then
    observer:UpdateStaticData("DoRaffle")
  elseif key == Server.TipsRecordServer.keys.SOLChallengeShopPanel then
    observer:UpdateStaticData("IsOpenedSOLChallengShopView")
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 289-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnTipsRecordUpdateMiniProgramReddot]
ReddotTrieEventLogic.OnTipsRecordUpdateMiniProgramReddot = function(key)
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.MiniProgram)
  if observer == nil then
    return
  end
  if key == Server.TipsRecordServer.keys.MiniProgramMsgRedDot then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 300-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnTipsRecordInitMiniProgramReddot]
ReddotTrieEventLogic.OnTipsRecordInitMiniProgramReddot = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.MiniProgram)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 307-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnTipsRecordUpdateVideoInspectReddot]
ReddotTrieEventLogic.OnTipsRecordUpdateVideoInspectReddot = function(key)
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.VideoInspect)
  if observer == nil then
    return
  end
  if key == Server.TipsRecordServer.keys.VideoInspectPanelShowRedDot then
    Module.Activity:ForceUpdateActivityRedDot(ActivityConfig.ActivityID.VideoInspect)
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 319-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnTipsRecordInitVideoInspectReddot]
ReddotTrieEventLogic.OnTipsRecordInitVideoInspectReddot = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.VideoInspect)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 326-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnUnlockNewExchangeIdListChanged]
ReddotTrieEventLogic.OnUnlockNewExchangeIdListChanged = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Shop)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 333-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnUpdateActivityTaskState]
ReddotTrieEventLogic.OnUpdateActivityTaskState = function(id)
end

-- Original source @ReddotTrieEventLogic.lua, lines 340-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnUpdateQuestState]
ReddotTrieEventLogic.OnUpdateQuestState = function(id)
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Quest)
  local rebirthObserver = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.RebornGrowthLine)
  if observer ~= nil and rebirthObserver ~= nil then
    rebirthObserver:UpdateStaticData()
    observer:UpdateStaticData()
    observer:UpdateDynamicDataNodes(EQuestDynamicDataType.EQuestDepartmentReddot)
    observer:UpdateDynamicDataNodes(EQuestDynamicDataType.EQuestSeasonReddot)
    observer:UpdateDynamicDataNodes(EQuestDynamicDataType.EQuestRebirthReddot)
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 352-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnLocalNewMailNumRefresh]
ReddotTrieEventLogic.OnLocalNewMailNumRefresh = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Mail)
  if observer ~= nil then
    observer:UpdateStaticData()
    observer:UpdateDynamicDataNodes(EMailDynamicDataType.NoticeMail)
    observer:UpdateDynamicDataNodes(EMailDynamicDataType.SystemMail)
    observer:UpdateDynamicDataNodes(EMailDynamicDataType.MessageMail)
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 363-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnCollectionRedDotUpdate]
ReddotTrieEventLogic.OnCollectionRedDotUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Collection)
  if observer ~= nil then
    observer:UpdateStaticData()
    observer:UpdateDynamicDataNodes(ECollectionDynamicDataType.WeaponSkin)
    observer:UpdateDynamicDataNodes(ECollectionDynamicDataType.MeleeWeaponSkin)
    observer:UpdateDynamicDataNodes(ECollectionDynamicDataType.MandelBrick)
    observer:UpdateDynamicDataNodes(ECollectionDynamicDataType.CommonProp)
    observer:UpdateDynamicDataNodes(ECollectionDynamicDataType.Hanging)
    observer:UpdateDynamicDataNodes(ECollectionDynamicDataType.SkinChallenge)
    observer:UpdateDynamicDataNodes(ECollectionDynamicDataType.PendantTheme)
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 377-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnCollectionHallRedDotUpdate]
ReddotTrieEventLogic.OnCollectionHallRedDotUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Collection)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 384-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnFetchFriendRedDot]
ReddotTrieEventLogic.OnFetchFriendRedDot = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Friend)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 391-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnFetchFriendDynamicRedDot]
ReddotTrieEventLogic.OnFetchFriendDynamicRedDot = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.FriendDynamic)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 398-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnFetchRankingListRedDot]
ReddotTrieEventLogic.OnFetchRankingListRedDot = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.RankingList)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 406-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnFetchRoleInfoRedDot]
ReddotTrieEventLogic.OnFetchRoleInfoRedDot = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.RoleInfo)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 413-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnChatLishChange]
ReddotTrieEventLogic.OnChatLishChange = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Chat)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 420-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnChatAppointChange]
ReddotTrieEventLogic.OnChatAppointChange = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.ChatMsgWidget)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 427-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnSeasonRankInfoUpdated]
ReddotTrieEventLogic.OnSeasonRankInfoUpdated = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Ranking)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 434-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnBlackSiteProduceRedDotUpdate]
ReddotTrieEventLogic.OnBlackSiteProduceRedDotUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.BlackSiteProduce)
  if observer then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 442-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnBlackSiteConstructRedDotUpdate]
ReddotTrieEventLogic.OnBlackSiteConstructRedDotUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.BlackSiteConstruct)
  if observer then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 450-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnTournamentInfoUpdate]
ReddotTrieEventLogic.OnTournamentInfoUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Tournament)
  if observer ~= nil then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 457-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_UpdateBattlePassInfoUpdate]
ReddotTrieEventLogic.UpdateBattlePassInfoUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.BattlePass)
  if observer then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 465-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_UpdateStoreInfoUpdate]
ReddotTrieEventLogic.UpdateStoreInfoUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Store)
  if observer then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 473-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_UpdateEsportsInfoUpdate]
ReddotTrieEventLogic.UpdateEsportsInfoUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Esports)
  if observer then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 481-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnPostCollectionDataChanged]
ReddotTrieEventLogic.OnPostCollectionDataChanged = function()
  local reddotTrieObserverTypeList = {
    EReddotTrieObserverType.ArmedForce
  }
  for _, reddotTrieObserverType in ipairs(reddotTrieObserverTypeList) do
    local observer = ReddotTrieLogic.GetObserver(reddotTrieObserverType)
    if observer then
      observer:UpdateStaticData()
    end
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 493-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_UpdateGlobalReddotFlag]
ReddotTrieEventLogic.UpdateGlobalReddotFlag = function()
  Module.ReddotTrie.Field:UpdateGlobalReddotFlag()
end

-- Original source @ReddotTrieEventLogic.lua, lines 497-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_UpdateGlobalReddotsVisibility]
ReddotTrieEventLogic.UpdateGlobalReddotsVisibility = function()
  Module.ReddotTrie.Field:UpdateReddotDotsVisibility()
end

-- Original source @ReddotTrieEventLogic.lua, lines 501-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_UpdateHeroLineData]
ReddotTrieEventLogic.UpdateHeroLineData = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Hero)
  if observer then
    observer:UpdateStaticData("NewUnlockArchive")
    observer:UpdateStaticData("CanTakeRewards")
    observer:UpdateDynamicDataNodes(EHeroDynamicDataType.ArchiveTyppe)
    loginfo("ReddotTrieEventLogic._UpdateHeroLineData 干员成长线红点更新")
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 512-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnTDMMapReddotUpdate]
ReddotTrieEventLogic.OnTDMMapReddotUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.TDMMap)
  if observer then
    observer:UpdateStaticData()
    observer:UpdateDynamicDataNodes(ETDMMapDynamicDataType.ModeRemind)
    observer:UpdateDynamicDataNodes(ETDMMapDynamicDataType.MapRemind)
    observer:UpdateDynamicDataNodes(ETDMMapDynamicDataType.CategoryRemind)
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 523-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnCollectionRoomReddotUpdate]
ReddotTrieEventLogic.OnCollectionRoomReddotUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.CollectionRoom)
  if observer then
    observer:UpdateStaticData("CollectionCanShelve")
    observer:UpdateStaticData("CabinetCanLevel")
    observer:UpdateDynamicDataNodes(ECollectionRoomDynamicDataType.PutIn)
    observer:UpdateDynamicDataNodes(ECollectionRoomDynamicDataType.LevelUp)
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 533-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnRebornGrowthLineReddotUpdate]
ReddotTrieEventLogic.OnRebornGrowthLineReddotUpdate = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.RebornGrowthLine)
  if observer then
    observer:UpdateStaticData()
    observer:UpdateDynamicDataNodes(ERebornGrowthLineDynamicDataType.ArchiveUnlock)
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 542-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnHeroGeneralRedPointChanged]
ReddotTrieEventLogic.OnHeroGeneralRedPointChanged = function(heroId)
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Hero)
  if observer then
    observer:UpdateStaticData("GeneralRedPoint")
    loginfo("ReddotTrieEventLogic._UpdateHeroLineData 干员通用红点更新")
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 550-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_UpdateHeroNewUnlockCommerceItemData]
ReddotTrieEventLogic.UpdateHeroNewUnlockCommerceItemData = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Hero)
  if observer then
    observer:UpdateStaticData("NewUnlockCommerceItem")
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 558-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnLiveRadioDataChanged]
ReddotTrieEventLogic.OnLiveRadioDataChanged = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.LiveRadio)
  if observer then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 566-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnPandoraShowRedpoint]
ReddotTrieEventLogic.OnPandoraShowRedpoint = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.MicroOfficialWeb)
  if observer then
    observer:UpdateStaticData()
  end
end

-- Original source @ReddotTrieEventLogic.lua, lines 575-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieEventLogic][string:_OnH5LiveRadioDataChanged]
ReddotTrieEventLogic.OnH5LiveRadioDataChanged = function()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.H5LiveRadio)
  if observer then
    observer:UpdateStaticData()
  end
end

return ReddotTrieEventLogic
