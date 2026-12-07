-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarUnlockLogic
-- Debug sources: @CommonBarUnlockLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarUnlockLogic = {}

-- Original source @CommonBarUnlockLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarUnlockLogic][string:RegClickedStateByLockIDProcess]
CommonBarUnlockLogic.RegClickedStateByLockIDProcess = function(barBtnUIIns, fSuccessOperaCallbackIns, lockData)
  return CommonBarUnlockLogic.InitBarBtnClickedState(barBtnUIIns, fSuccessOperaCallbackIns, lockData)
end

-- Original source @CommonBarUnlockLogic.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarUnlockLogic][string:RegClickedStateByCheckCallbackProcess]
CommonBarUnlockLogic.RegClickedStateByCheckCallbackProcess = function(btnUIIns, fCheckBeforeClickCallbackIns, fSuccessOperaCallbackIns, fFailureOperaCallbackIns)
  return CommonBarUnlockLogic.InitBtnLockStateComponent(btnUIIns, fCheckBeforeClickCallbackIns, fSuccessOperaCallbackIns, fFailureOperaCallbackIns)
end

-- Original source @CommonBarUnlockLogic.lua, lines 22-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarUnlockLogic][string:InitBarBtnClickedState]
CommonBarUnlockLogic.InitBarBtnClickedState = function(barBtnUIIns, fParamSuccessCallbackIns, lockData)
  if lockData.uiNavID and UITable[lockData.uiNavID] then
    if barBtnUIIns and not hasdestroy(barBtnUIIns) then
      local fParamFailureOperaCallbackIns = SafeCallBack(lockData.fFailedCallback, lockData.failedCallbackCaller)
      local fFailureOperaCallbackIns = CreateCallBack(function(barBtnUIIns)
        if lockData.firstLockID and Module.ModuleSwitcher:CheckModuleSwitcher(lockData.firstLockID) ~= EFirstLockResult.Open then
          Module.ModuleSwitcher:ModuleOpenByCheck(lockData.firstLockID, lockData.uiNavID, nil, fParamFailureOperaCallbackIns)
        elseif fParamFailureOperaCallbackIns then
          fParamFailureOperaCallbackIns()
        else
          Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.ModuleSwitcher.Config.Loc.ModuleCheckClose)
        end
      end, barBtnUIIns)
      local fSuccessOperaCallbackIns = fParamSuccessCallbackIns
      local fCustomCheckerCallbackIns
      if lockData.fCustomLockChecker and type(lockData.fCustomLockChecker) == "function" then
        fCustomCheckerCallbackIns = SafeCallBack(lockData.fCustomLockChecker, lockData.customLockCheckerCaller)
      end
      local fCheckBeforeClickCallbackIns = CreateCallBack(CommonBarUnlockLogic.CheckCanBeClicked, barBtnUIIns)
      local barBtnData = {
        firstLockID = lockData.firstLockID,
        secondLockID = lockData.secondLockID,
        uiNavID = lockData.uiNavID,
        fSuccessOperaCallbackIns = fSuccessOperaCallbackIns,
        fFailureOperaCallbackIns = fFailureOperaCallbackIns,
        fCustomCheckerCallbackIns = fCustomCheckerCallbackIns
      }
      barBtnUIIns.barBtnData = barBtnData
      barBtnUIIns.bCacheUnlock = true
      CommonBarUnlockLogic.InitBtnLockStateComponent(barBtnUIIns, fCheckBeforeClickCallbackIns, fSuccessOperaCallbackIns, fFailureOperaCallbackIns)
      barBtnUIIns:SetLockData(lockData)
    end
  else
    logerror("topTabGroupRegInfo.tabOpenUIIDList uiNavID is nil")
  end
end

-- Original source @CommonBarUnlockLogic.lua, lines 71-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarUnlockLogic][string:InitBtnLockStateComponent]
CommonBarUnlockLogic.InitBtnLockStateComponent = function(btnUIIns, fCheckBeforeClickCallbackIns, fSuccessOperaCallbackIns, fFailureOperaCallbackIns)
  btnUIIns._fCanBeClickCondition = nil
  btnUIIns._canBeClickConditionCaller = nil

  function btnUIIns.SetCanBeClicked(btnUIIns, fConditionFunc, inst)
    btnUIIns._fCanBeClickCondition = fConditionFunc
    btnUIIns._canBeClickConditionCaller = inst
  end

  function btnUIIns.IsCanBeClicked(btnUIIns)
    if btnUIIns._fCanBeClickCondition then
      if btnUIIns._canBeClickConditionCaller then
        return btnUIIns._fCanBeClickCondition(btnUIIns._canBeClickConditionCaller)
      else
        return btnUIIns._fCanBeClickCondition()
      end
    end
    return true
  end

  local function OnWidgetClicked()
    if btnUIIns:IsCanBeClicked() then
      if fSuccessOperaCallbackIns then
        fSuccessOperaCallbackIns(btnUIIns)
      end
    elseif fFailureOperaCallbackIns then
      fFailureOperaCallbackIns(btnUIIns)
    end
  end

  if btnUIIns.SetBtnClickedCallback then
    btnUIIns:SetBtnClickedCallback(OnWidgetClicked)
  else
    btnUIIns:SetCppValue("bHandleClick", true)
    btnUIIns:SetCppValue("bSwallowClick", false)
    btnUIIns.OnClicked = OnWidgetClicked
  end
  btnUIIns:SetCanBeClicked(fCheckBeforeClickCallbackIns)
  btnUIIns:RemoveLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock)
  btnUIIns:RemoveLuaEvent(Module.ModuleUnlock.Config.evtOnUnlockStateChanged)
  btnUIIns:RemoveLuaEvent(Server.ModuleSwitcherServer.Events.evtModuleSwitcherUpdated)
  btnUIIns:RemoveLuaEvent(Module.LobbySOLChallenge.Config.Events.evtOnAdvanceSettleStateChanged)
  btnUIIns.OnUpdateLockStyle = CreateCallBack(function(btnUIIns)
    CommonBarUnlockLogic.UpdateLockStyle(btnUIIns, fCheckBeforeClickCallbackIns)
  end, btnUIIns)
  btnUIIns:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, btnUIIns.OnUpdateLockStyle, btnUIIns, true)
  btnUIIns:AddLuaEvent(Module.ModuleUnlock.Config.evtOnUnlockStateChanged, btnUIIns.OnUpdateLockStyle, btnUIIns, true)
  btnUIIns:AddLuaEvent(Server.ModuleSwitcherServer.Events.evtModuleSwitcherUpdated, btnUIIns.OnUpdateLockStyle, btnUIIns, true)
  btnUIIns:AddLuaEvent(Module.LobbySOLChallenge.Config.Events.evtOnAdvanceSettleStateChanged, btnUIIns.OnUpdateLockStyle, btnUIIns, true)
  CommonBarUnlockLogic.UpdateLockStyle(btnUIIns, fCheckBeforeClickCallbackIns)
end

-- Original source @CommonBarUnlockLogic.lua, lines 138-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarUnlockLogic][string:__DebugOnly_SwitchModuleID]
CommonBarUnlockLogic.DebugOnly_SwitchModuleID = function(secondLockID)
  if not secondLockID then
    return "secondLockID NOCONFIG"
  end
  if secondLockID == SwitchModuleID.ModuleNone then
    return "SwitchModuleID.ModuleNone"
  end
  if secondLockID == SwitchModuleID.ModuleSafehouse then
    return "SwitchModuleID.ModuleSafehouse"
  end
  if secondLockID == SwitchModuleID.ModuleSafehouseMatFill then
    return "SwitchModuleID.ModuleSafehouseMatFill"
  end
  if secondLockID == SwitchModuleID.ModuleSafehouseProduce then
    return "SwitchModuleID.ModuleSafehouseProduce"
  end
  if secondLockID == SwitchModuleID.ModuleSafehouseUpgrade then
    return "SwitchModuleID.ModuleSafehouseUpgrade"
  end
  if secondLockID == SwitchModuleID.ModuleAuctionBuy then
    return "SwitchModuleID.ModuleAuctionBuy"
  end
  if secondLockID == SwitchModuleID.ModuleAuctionSell then
    return "SwitchModuleID.ModuleAuctionSell"
  end
  if secondLockID == SwitchModuleID.ModuleArmedLow then
    return "SwitchModuleID.ModuleArmedLow"
  end
  if secondLockID == SwitchModuleID.ModuleArmedMiddle then
    return "SwitchModuleID.ModuleArmedMiddle"
  end
  if secondLockID == SwitchModuleID.ModuleArmedHigh then
    return "SwitchModuleID.ModuleArmedHigh"
  end
  if secondLockID == SwitchModuleID.ModuleRecommendPreset then
    return "SwitchModuleID.ModuleRecommendPreset"
  end
  if secondLockID == SwitchModuleID.ModuleABTLobbyMP then
    return "SwitchModuleID.ModuleABTLobbyMP"
  end
  if secondLockID == SwitchModuleID.ModuleMallBattleStore then
    return "SwitchModuleID.ModuleMallBattleStore"
  end
  if secondLockID == SwitchModuleID.ModuleMallHealStore then
    return "SwitchModuleID.ModuleMallHealStore"
  end
  if secondLockID == SwitchModuleID.ModuleMallSupportStore then
    return "SwitchModuleID.ModuleMallSupportStore"
  end
  if secondLockID == SwitchModuleID.ModuleMallTacticsStore then
    return "SwitchModuleID.ModuleMallTacticsStore"
  end
  if secondLockID == SwitchModuleID.ModuleMallResearchStore then
    return "SwitchModuleID.ModuleMallResearchStore"
  end
  if secondLockID == SwitchModuleID.ModuleRankSOL then
    return "SwitchModuleID.ModuleRankSOL"
  end
  if secondLockID == SwitchModuleID.ModuleScoreMP then
    return "SwitchModuleID.ModuleScoreMP"
  end
  if secondLockID == SwitchModuleID.ModuleDailyTaskSOL then
    return "SwitchModuleID.ModuleDailyTaskSOL"
  end
  if secondLockID == SwitchModuleID.ModuleDailyTaskMP then
    return "SwitchModuleID.ModuleDailyTaskMP"
  end
  if secondLockID == SwitchModuleID.ModuleBattlePass then
    return "SwitchModuleID.ModuleBattlePass"
  end
  if secondLockID == SwitchModuleID.ModuleShop then
    return "SwitchModuleID.ModuleShop"
  end
  if secondLockID == SwitchModuleID.ModuleMarket then
    return "SwitchModuleID.ModuleMarket"
  end
  if secondLockID == SwitchModuleID.ModulePromptModeLobby then
    return "SwitchModuleID.ModulePromptModeLobby"
  end
  if secondLockID == SwitchModuleID.ModulePromptSOL then
    return "SwitchModuleID.ModulePromptSOL"
  end
  if secondLockID == SwitchModuleID.ModulePromptMP then
    return "SwitchModuleID.ModulePromptMP"
  end
  if secondLockID == SwitchModuleID.ModuleMPAttackDefend then
    return "SwitchModuleID.ModuleMPAttackDefend"
  end
  if secondLockID == SwitchModuleID.ModuleMPOccupy then
    return "SwitchModuleID.ModuleMPOccupy"
  end
  if secondLockID == SwitchModuleID.ModuleMPOccupyQuick then
    return "SwitchModuleID.ModuleMPOccupyQuick"
  end
  if secondLockID == SwitchModuleID.ModuleWorldChat then
    return "SwitchModuleID.ModuleWorldChat"
  end
  return tostring(secondLockID)
end

-- Original source @CommonBarUnlockLogic.lua, lines 176-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarUnlockLogic][string:__DebugOnly_SwitchSystemID]
CommonBarUnlockLogic.DebugOnly_SwitchSystemID = function(firstLockID)
  if not firstLockID then
    return "firstLockID NOCONFIG"
  end
  if firstLockID == SwitchSystemID.SwitchSystemNone then
    return "SwitchSystemID.SwitchSystemNone"
  end
  if firstLockID == SwitchSystemID.SwitchSyetemActivity then
    return "SwitchSystemID.SwitchSyetemActivity"
  end
  if firstLockID == SwitchSystemID.SwitchSyetemStore then
    return "SwitchSystemID.SwitchSyetemStore"
  end
  if firstLockID == SwitchSystemID.SwitchSyetemBattlePass then
    return "SwitchSystemID.SwitchSyetemBattlePass"
  end
  if firstLockID == SwitchSystemID.SwitchSyetemTssReport then
    return "SwitchSystemID.SwitchSyetemTssReport"
  end
  if firstLockID == SwitchSystemID.SwitchSyetemSocialShare then
    return "SwitchSystemID.SwitchSyetemSocialShare"
  end
  if firstLockID == SwitchSystemID.SwitchSyetemLobbyEntranceSOL then
    return "SwitchSystemID.SwitchSyetemLobbyEntranceSOL"
  end
  if firstLockID == SwitchSystemID.SwitchSyetemLobbyEntranceMP then
    return "SwitchSystemID.SwitchSyetemLobbyEntranceMP"
  end
  if firstLockID == SwitchSystemID.SwitchSystemBHD then
    return "SwitchSystemID.SwitchSystemBHD"
  end
  if firstLockID == SwitchSystemID.SwitchSystemFacePop then
    return "SwitchSystemID.SwitchSystemFacePop"
  end
  if firstLockID == SwitchSystemID.SwitchSystemSOLRoom then
    return "SwitchSystemID.SwitchSystemSOLRoom"
  end
  if firstLockID == SwitchSystemID.SwitchSystemMPRoom then
    return "SwitchSystemID.SwitchSystemMPRoom"
  end
  if firstLockID == SwitchSystemID.SwitchSystemHeroLobby then
    return "SwitchSystemID.SwitchSystemHeroLobby"
  end
  if firstLockID == SwitchSystemID.SwitchSystemMarket then
    return "SwitchSystemID.SwitchSystemMarket"
  end
  if firstLockID == SwitchSystemID.SwitchSystemLive then
    return "SwitchSystemID.SwitchSystemLive"
  end
  if firstLockID == SwitchSystemID.SwitchSystemLiveRadio then
    return "SwitchSystemID.SwitchSystemLiveRadio"
  end
  if firstLockID == SwitchSystemID.SwitchSystemCustomerService then
    return "SwitchSystemID.SwitchSystemCustomerService"
  end
  if firstLockID == SwitchSystemID.SwitchSystemMapBoardSnake then
    return "SwitchSystemID.SwitchSystemMapBoardSnake"
  end
  if firstLockID == SwitchSystemID.SwitchSystemMapBoardValkyr then
    return "SwitchSystemID.SwitchSystemMapBoardValkyr"
  end
  if firstLockID == SwitchSystemID.SwitchSystemScanCodeLogin then
    return "SwitchSystemID.SwitchSystemScanCodeLogin"
  end
  if firstLockID == SwitchSystemID.SwitchSandBoxMapPoint1 then
    return "SwitchSystemID.SwitchSandBoxMapPoint1"
  end
  if firstLockID == SwitchSystemID.SwitchSandBoxMapPoint2 then
    return "SwitchSystemID.SwitchSandBoxMapPoint2"
  end
  if firstLockID == SwitchSystemID.SwitchSandBoxMapPoint3 then
    return "SwitchSystemID.SwitchSandBoxMapPoint3"
  end
  if firstLockID == SwitchSystemID.SwitchSandBoxMapPoint4 then
    return "SwitchSystemID.SwitchSandBoxMapPoint4"
  end
  if firstLockID == SwitchSystemID.SwitchSandBoxMapPoint5 then
    return "SwitchSystemID.SwitchSandBoxMapPoint5"
  end
  if firstLockID == SwitchSystemID.SwitchSandBoxMapPoint6 then
    return "SwitchSystemID.SwitchSandBoxMapPoint6"
  end
  if firstLockID == SwitchSystemID.SwitchSandBoxMapPoint7 then
    return "SwitchSystemID.SwitchSandBoxMapPoint7"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActWeChatWelfare then
    return "SwitchSystemID.SwitchSystemOpActWeChatWelfare"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActWeChatPrivilege then
    return "SwitchSystemID.SwitchSystemOpActWeChatPrivilege"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActWeChatVideoChannel then
    return "SwitchSystemID.SwitchSystemOpActWeChatVideoChannel"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActQQChannel then
    return "SwitchSystemID.SwitchSystemOpActQQChannel"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActQQPrivilege then
    return "SwitchSystemID.SwitchSystemOpActQQPrivilege"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActQQBonusCenter then
    return "SwitchSystemID.SwitchSystemOpActQQBonusCenter"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActQQGameHub then
    return "SwitchSystemID.SwitchSystemOpActQQGameHub"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActXYClub then
    return "SwitchSystemID.SwitchSystemOpActXYClub"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActMinorProtection then
    return "SwitchSystemID.SwitchSystemOpActMinorProtection"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActWeChatGameHub then
    return "SwitchSystemID.SwitchSystemOpActWeChatGameHub"
  end
  if firstLockID == SwitchSystemID.SwitchSystemMicroOfficialWeb then
    return "SwitchSystemID.SwitchSystemMicroOfficialWeb"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpenFriend then
    return "SwitchSystemID.SwitchSystemOpenFriend"
  end
  if firstLockID == SwitchSystemID.SwitchSystemCollection then
    return "SwitchSystemID.SwitchSystemCollection"
  end
  if firstLockID == SwitchSystemID.SwitchSystemWeaponAssembly then
    return "SwitchSystemID.SwitchSystemWeaponAssembly"
  end
  if firstLockID == SwitchSystemID.SwitchSystemVehicle then
    return "SwitchSystemID.SwitchSystemVehicle"
  end
  if firstLockID == SwitchSystemID.SwitchSystemReputationScore then
    return "SwitchSystemID.SwitchSystemReputationScore"
  end
  if firstLockID == SwitchSystemID.SwitchSystemOpActPerks then
    return "SwitchSystemID.SwitchSystemOpActPerks"
  end
  if firstLockID == SwitchSystemID.SwitchSystemAgeRestrictionSign then
    return "SwitchSystemID.SwitchSystemAgeRestrictionSign"
  end
  if firstLockID == SwitchSystemID.SwitchSystemWeaponAssemblySkin then
    return "SwitchSystemID.SwitchSystemWeaponAssemblySkin"
  end
  if firstLockID == SwitchSystemID.SwitchSystemVehicleSkin then
    return "SwitchSystemID.SwitchSystemVehicleSkin"
  end
  if firstLockID == SwitchSystemID.SubShareScreenshot then
    return "SwitchSystemID.SubShareScreenshot"
  end
  if firstLockID == SwitchSystemID.SubShareBasicInformation then
    return "SwitchSystemID.SubShareBasicInformation"
  end
  if firstLockID == SwitchSystemID.SubShareHistoricalResultsList then
    return "SwitchSystemID.SubShareHistoricalResultsList"
  end
  if firstLockID == SwitchSystemID.SubShareObtainOperator then
    return "SwitchSystemID.SubShareObtainOperator"
  end
  if firstLockID == SwitchSystemID.SubShareGetOperatorSkin then
    return "SwitchSystemID.SubShareGetOperatorSkin"
  end
  if firstLockID == SwitchSystemID.SubShareOperatorSkinAssets then
    return "SwitchSystemID.SubShareOperatorSkinAssets"
  end
  if firstLockID == SwitchSystemID.SubShareGetMeleeWeapons then
    return "SwitchSystemID.SubShareGetMeleeWeapons"
  end
  if firstLockID == SwitchSystemID.SubShareMeleeWeaponAssets then
    return "SwitchSystemID.SubShareMeleeWeaponAssets"
  end
  if firstLockID == SwitchSystemID.SubShareObtainMetaphysicalSkin then
    return "SwitchSystemID.SubShareObtainMetaphysicalSkin"
  end
  if firstLockID == SwitchSystemID.SubShareMetaphysicalGunSkin then
    return "SwitchSystemID.SubShareMetaphysicalGunSkin"
  end
  if firstLockID == SwitchSystemID.SubShareAdvancedGunSkin then
    return "SwitchSystemID.SubShareAdvancedGunSkin"
  end
  if firstLockID == SwitchSystemID.SubShareAdvancedGunSkinAssets then
    return "SwitchSystemID.SubShareAdvancedGunSkinAssets"
  end
  if firstLockID == SwitchSystemID.SubShareSObtainLowGunSkin then
    return "SwitchSystemID.SubShareSObtainLowGunSkin"
  end
  if firstLockID == SwitchSystemID.SubShareLowGunSkinAssets then
    return "SwitchSystemID.SubShareLowGunSkinAssets"
  end
  if firstLockID == SwitchSystemID.SubShareSOLSettlementRecord then
    return "SwitchSystemID.SubShareSOLSettlementRecord"
  end
  if firstLockID == SwitchSystemID.SubShareSOLSettlementHighlightFace then
    return "SwitchSystemID.SubShareSOLSettlementHighlightFace"
  end
  if firstLockID == SwitchSystemID.SubShareMPSettlementPersonalTeam then
    return "SwitchSystemID.SubShareMPSettlementPersonalTeam"
  end
  if firstLockID == SwitchSystemID.SubShareQQDirectionTeam then
    return "SwitchSystemID.SubShareQQDirectionTeam"
  end
  if firstLockID == SwitchSystemID.SubShareQQNonDirectionTeam then
    return "SwitchSystemID.SubShareQQNonDirectionTeam"
  end
  if firstLockID == SwitchSystemID.SubShareWXDirectionTeam then
    return "SwitchSystemID.SubShareWXDirectionTeam"
  end
  if firstLockID == SwitchSystemID.SubShareWXNonDirectionTeam then
    return "SwitchSystemID.SubShareWXNonDirectionTeam"
  end
  if firstLockID == SwitchSystemID.MapBoardSnakePointForest then
    return "SwitchSystemID.MapBoardSnakePointForest"
  end
  if firstLockID == SwitchSystemID.MapBoardSnakePointDam then
    return "SwitchSystemID.MapBoardSnakePointDam"
  end
  if firstLockID == SwitchSystemID.MapBoardSnakePointAerospace then
    return "SwitchSystemID.MapBoardSnakePointAerospace"
  end
  if firstLockID == SwitchSystemID.MapBoardSnakePointCoda then
    return "SwitchSystemID.MapBoardSnakePointCoda"
  end
  if firstLockID == SwitchSystemID.MapBoardSnakePointBuck then
    return "SwitchSystemID.MapBoardSnakePointBuck"
  end
  if firstLockID == SwitchSystemID.MapBoardSnakePointVal then
    return "SwitchSystemID.MapBoardSnakePointVal"
  end
  if firstLockID == SwitchSystemID.QQPrivilegeSettlementBonus then
    return "SwitchSystemID.QQPrivilegeSettlementBonus"
  end
  if firstLockID == SwitchSystemID.QQPrivilegePersonalHomepageDisplay then
    return "SwitchSystemID.QQPrivilegePersonalHomepageDisplay"
  end
  if firstLockID == SwitchSystemID.QQPrivilegeFriendsInterfaceDisplay then
    return "SwitchSystemID.QQPrivilegeFriendsInterfaceDisplay"
  end
  if firstLockID == SwitchSystemID.QQPrivilegeRankingListDisplay then
    return "SwitchSystemID.QQPrivilegeRankingListDisplay"
  end
  if firstLockID == SwitchSystemID.WeChatPrivilegeSettlementBonus then
    return "SwitchSystemID.WeChatPrivilegeSettlementBonus"
  end
  if firstLockID == SwitchSystemID.WeChatPrivilegePersonalHomepageDisplay then
    return "SwitchSystemID.WeChatPrivilegePersonalHomepageDisplay"
  end
  if firstLockID == SwitchSystemID.WeChatPrivilegeFriendsInterfaceDisplay then
    return "SwitchSystemID.WeChatPrivilegeFriendsInterfaceDisplay"
  end
  if firstLockID == SwitchSystemID.WeChatPrivilegeRankingListDisplay then
    return "SwitchSystemID.WeChatPrivilegeRankingListDisplay"
  end
  if firstLockID == SwitchSystemID.SwitchSystemFeedback then
    return "SwitchSystemID.SwitchSystemFeedback"
  end
  return tostring(firstLockID)
end

-- Original source @CommonBarUnlockLogic.lua, lines 266-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarUnlockLogic][string:CheckCanBeClicked]
CommonBarUnlockLogic.CheckCanBeClicked = function(barBtnUIIns)
  local barBtnData = barBtnUIIns.barBtnData
  if barBtnData then
    if barBtnData.fCustomCheckerCallbackIns then
      local blocked = barBtnData.fCustomCheckerCallbackIns(barBtnUIIns)
      if blocked == nil then
        blocked = true
      end
      local bUnlock = not blocked
      logwarning("[ Lock State ] CommonBarUnlockLogic.CheckCanBeClicked fCustomCheckerCallbackIns 自定义锁 无视lockID", barBtnUIIns, CommonBarUnlockLogic.__DebugOnly_SwitchSystemID(barBtnData.firstLockID), bUnlock)
      return bUnlock
    elseif barBtnData.firstLockID and Module.ModuleSwitcher:CheckModuleSwitcher(barBtnData.firstLockID) ~= EFirstLockResult.Open then
      logwarning("[ Lock State ] CommonBarUnlockLogic.CheckCanBeClicked 第一把锁", barBtnUIIns, CommonBarUnlockLogic.__DebugOnly_SwitchSystemID(barBtnData.firstLockID), false)
      return false
    elseif barBtnData.secondLockID then
      local bUnlock = Module.ModuleUnlock:IsModuleUnlock(barBtnData.secondLockID)
      logwarning("[ Lock State ] CommonBarUnlockLogic.CheckCanBeClicked 第二把锁", barBtnUIIns, CommonBarUnlockLogic.__DebugOnly_SwitchModuleID(barBtnData.secondLockID), bUnlock)
      return bUnlock
    else
      logwarning("[ Lock State ] CommonBarUnlockLogic.CheckCanBeClicked 均已解锁", barBtnUIIns, CommonBarUnlockLogic.__DebugOnly_SwitchModuleID(barBtnData.secondLockID), true)
      return true
    end
  end
  logwarning("[ Lock State ] CommonBarUnlockLogic.CheckCanBeClicked 均已解锁", barBtnUIIns, CommonBarUnlockLogic.__DebugOnly_SwitchModuleID(barBtnData.secondLockID), true)
  return true
end

-- Original source @CommonBarUnlockLogic.lua, lines 297-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarUnlockLogic][string:UpdateLockStyle]
CommonBarUnlockLogic.UpdateLockStyle = function(btnUIIns, fCheckBeforeClickCallbackIns)
  if btnUIIns.wtLockImage == nil then
    btnUIIns.wtLockImage = btnUIIns:Wnd("DFImage_Lock", UIImage)
  end
  local bUnlock = true
  if fCheckBeforeClickCallbackIns then
    bUnlock = fCheckBeforeClickCallbackIns()
  end
  local bDisappearHandle = false
  local barBtnData = btnUIIns.barBtnData
  if barBtnData and not bUnlock and barBtnData.firstLockID and Module.ModuleSwitcher:CheckModuleSwitcher(barBtnData.firstLockID) == EFirstLockResult.Disappear then
    logwarning("[ Lock State ] CommonBarUnlockLogic.CheckCanBeClicked 第一把锁 Disappear", btnUIIns, CommonBarUnlockLogic.__DebugOnly_SwitchSystemID(barBtnData.firstLockID))
    bDisappearHandle = true
  end
  if bDisappearHandle then
    btnUIIns.bViewInitialHide = true
    btnUIIns.bDisappearHandle = true
    if btnUIIns.SetVisibility then
      btnUIIns:SetVisibility(ESlateVisibility.Collapsed)
    end
  else
    if btnUIIns.bDisappearHandle then
      btnUIIns:SetVisibility(ESlateVisibility.Visible)
      logwarning("[ Lock State ] CommonBarUnlockLogic.CheckCanBeClicked 第一把锁 从消失解开 Disappear -> Visible", btnUIIns, CommonBarUnlockLogic.__DebugOnly_SwitchSystemID(barBtnData.firstLockID))
    end
    if btnUIIns.wtLockImage then
      if btnUIIns.BP_SetIsLockStyle then
        btnUIIns:BP_SetIsLockStyle(not bUnlock)
      end
      if bUnlock then
        btnUIIns.wtLockImage:SetVisibility(ESlateVisibility.Collapsed)
        if btnUIIns.unlockAni then
          if btnUIIns.bCacheUnlock == false then
            btnUIIns:PlayDelayAnimWhenShow(btnUIIns.unlockAni)
          else
            btnUIIns:SkipDelayAniWhenShow(btnUIIns.unlockAni)
          end
        end
        if btnUIIns.bDisappearHandle then
          logwarning("[ Lock State ] CommonBarUnlockLogic.CheckCanBeClicked 第一把锁 从消失到显示 Disappear -> Visible", btnUIIns, "第一把锁：", CommonBarUnlockLogic.__DebugOnly_SwitchSystemID(barBtnData.firstLockID), "第二把锁:", CommonBarUnlockLogic.__DebugOnly_SwitchModuleID(barBtnData.secondLockID), "当前状态:解锁状态", bUnlock)
        end
      else
        btnUIIns:SkipDelayAniWhenShow(btnUIIns.unlockAni)
        btnUIIns.wtLockImage:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        if btnUIIns.bDisappearHandle then
          logwarning("[ Lock State ] CommonBarUnlockLogic.CheckCanBeClicked 第一把锁 从消失到显示 Disappear -> Visible", btnUIIns, "第一把锁：", CommonBarUnlockLogic.__DebugOnly_SwitchSystemID(barBtnData.firstLockID), "第二把锁:", CommonBarUnlockLogic.__DebugOnly_SwitchModuleID(barBtnData.secondLockID), "当前状态:加上锁状态", bUnlock)
        end
      end
    end
    btnUIIns.bDisappearHandle = false
  end
  btnUIIns.bCacheUnlock = bUnlock
end

-- Original source @CommonBarUnlockLogic.lua, lines 370-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarUnlockLogic][string:TryUpdateWithLockData]
CommonBarUnlockLogic.TryUpdateWithLockData = function(lockDataCache, tabIdx, uiIns)
  local bLockUpdate = false
  if lockDataCache then
    local lockData = lockDataCache[tabIdx]
    if lockData then
      if lockData:GetBindWidget() == nil then
        lockData:BindWidget(uiIns)
        bLockUpdate = true
      elseif lockData:GetBindWidget() ~= uiIns then
        lockData:UnbindWidget()
        lockData:BindWidget(uiIns)
        bLockUpdate = true
      elseif lockData:GetBindWidget() == uiIns then
        lockData:UpdateWidgetState()
        bLockUpdate = true
      end
    end
  end
  if not bLockUpdate then
    if uiIns.SetIsLocked then
      uiIns:SetIsLocked(false)
    end
    if uiIns.BP_SetIsLocked then
      uiIns:BP_SetIsLocked(false)
    end
    if uiIns.SetVisibility then
      uiIns:SetVisibility(ESlateVisibility.Visible)
    end
  end
end

return CommonBarUnlockLogic
