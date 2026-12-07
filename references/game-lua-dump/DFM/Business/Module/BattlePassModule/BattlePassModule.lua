-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlePassModule.BattlePassModule
-- Debug sources: @BattlePassModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePassModule = {}

-- Original source @BattlePassModule.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:Ctor]
BattlePassModule.Ctor = function(self)
end

-- Original source @BattlePassModule.lua, lines 21-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnInitModule]
BattlePassModule.OnInitModule = function(self)
  self:AddLuaEvent(Server.BattlePassServer.Events.evtBattlePassShowSettlement, self.OnBattlePassShowSettlement, self)
  self:AddLuaEvent(Server.BattlePassServer.Events.evtBattlePassInfoUpdate, self.OnBattlePassInfoUpdate, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self.OnStackViewChange, self)
  self:AddLuaEvent(Server.BattlePassServer.Events.evtBattlePassUnlock, self.OnBattlePassUnlock, self)
  self:AddLuaEvent(LuaGlobalEvents.evtSceneLoaded, self.OnEnterHallDisplayStage, self)
end

-- Original source @BattlePassModule.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnDestroyModule]
BattlePassModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @BattlePassModule.lua, lines 50-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnGameFlowChangeLeave]
BattlePassModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @BattlePassModule.lua, lines 64-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnEnterHallDisplayStage]
BattlePassModule.OnEnterHallDisplayStage = function(self, curSubStageType)
  if curSubStageType == ESubStage.HallBattlePass then
    local BPDisplayCtrl = BattlePassLogic:GetBPDisplayCtrl()
    if BPDisplayCtrl then
      BPDisplayCtrl.CameraCtrlComponent.HallCameraMovedDone:Add(CreateCPlusCallBack(self.OnCameraMoveDone, self))
    end
  end
end

-- Original source @BattlePassModule.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnLoadingLogin2Frontend]
BattlePassModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  BattlePassLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @BattlePassModule.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnLoadingGame2Frontend]
BattlePassModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  BattlePassLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @BattlePassModule.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnLoadingFrontend2Game]
BattlePassModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  BattlePassLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @BattlePassModule.lua, lines 98-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:ShowBattleProcess]
BattlePassModule.ShowBattleProcess = function(self, iUINameID, eOrigin, param1, param2)
  if Server.BattlePassServer:IsServerDataInfoInit() and Server.BattlePassServer:IsSeasonEnd() then
    Module.CommonTips:ShowSimpleTip(Module.BattlePass.Config.Loc.SeasonEndPrompt)
    return
  end
  logerror("BattlePassModule:ShowBattleProcess iUINameID", iUINameID, "eOrigin", eOrigin, "param1", param1, "param2", param2)

  local function fShowBattlePassUI()
    self:ShowBattleProcessSub(iUINameID, param1, param2)
  end

  if eOrigin then
    self.Field:SetOriginType(eOrigin)
  end
  if not Facade.ConfigManager:GetBoolean("BattlePassPlayedVideo", false) then
    local function fShowCoverPicture()
      if not Server.MatchServer:GetIsWaitForGotoGame() then
        Facade.UIManager:AsyncShowUI(UIName2ID.BattlePassCoverPicture, nil, nil, fShowBattlePassUI)
      end
    end
    
    if Server.BattlePassServer:GetVideoRowName() ~= "" then
      BattlePassLogic.PlayVideo(self, fShowCoverPicture)
    else
      fShowCoverPicture()
    end
    Facade.ConfigManager:SetBoolean("BattlePassPlayedVideo", true)
  else
    fShowBattlePassUI()
  end
end

-- Original source @BattlePassModule.lua, lines 140-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:ShowBattleProcessSub]
BattlePassModule.ShowBattleProcessSub = function(self, UINameID, param1, param2)
  if Server.BattlePassServer:IsServerDataInfoInit() then
    Facade.UIManager:CommitTransition(true)
    local iItemID = BattlePassLogic.GetOpenStackUIShowItemID(UINameID, param1, param2)
    local eSubStage = ESubStage.HallBattlePass
    if Module.BattlePass.Field:GetIsEnableRewardShowOptmz() then
      eSubStage = BattlePassShowRewardLogic.GetSubStageByItemID(iItemID) or eSubStage
    else
      eSubStage = BattlePassLogic.GetSubStageByItemID(iItemID)
    end
    loginfo("BattlePassModule:ShowBattleProcessSub() calc pre iItemID", iItemID, "eSubStage", eSubStage)
    Facade.UIManager:CommitTransition(true)
    
    local function fAllLevelFinishCallback()
      if eSubStage == ESubStage.HallBattlePass then
        Facade.GameFlowManager:EnterSubStage(eSubStage)
        local sDisplayType = "Main"
        if Module.BattlePass.Field:GetIsEnableRewardShowOptmz() then
          sDisplayType = BattlePassShowRewardLogic.GetDisplayTypeByItemID(iItemID, UIName2ID.BattlePassMain)
        else
          sDisplayType = BattlePassLogic.GetRewardDisplayType(iItemID, UIName2ID.BattlePassMain)
        end
        Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.HallBattlePass, "SetDisplayType", sDisplayType)
        if sDisplayType ~= "OtherScene" then
          Module.BattlePass.Field:SetLastSelectRewardDisplayType(sDisplayType)
        end
        if Module.BattlePass.Field:GetIsEnableRewardShowOptmz() then
          BattlePassShowRewardLogic.ResetBPPlane()
        else
          BattlePassLogic.HidePlatReward()
        end
      end
      if eSubStage == ESubStage.HallHero then
        Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSyetemBattlePass, UIName2ID.BattlePassStack, nil, BattlePassLogic.OnStackCreateFinished, nil, UINameID, param1, param2)
        Facade.UIManager:CommitTransition(false)
        Facade.GameFlowManager:EnterSubStage(eSubStage)
        Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetDisplayType", "CharacterFar")
      else
        Timer.DelayCall(0.2, function()
          Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSyetemBattlePass, UIName2ID.BattlePassStack, nil, BattlePassLogic.OnStackCreateFinished, nil, UINameID, param1, param2)
          Facade.UIManager:CommitTransition(false)
          Facade.GameFlowManager:EnterSubStage(eSubStage)
        end)
      end
    end
    
    Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(eSubStage, true, nil, fAllLevelFinishCallback, false, 30)
  else
    loginfo("BattlePassModule:ShowBattleProcessSub() no server data")
    Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSyetemBattlePass, UIName2ID.BattlePassStack, nil, BattlePassLogic.OnStackCreateFinished, nil, UINameID, param1, param2)
  end
end

-- Original source @BattlePassModule.lua, lines 204-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:ShowBattleProcessByJump]
BattlePassModule.ShowBattleProcessByJump = function(self, iUINameID, eOrigin, param1, param2)
  local JumpIndex = Module.Jump.Field:GetCurrentJumpIndex()
  local JumpSingleData = Module.Jump.Field:GetCurrentJumpSingleData(JumpIndex)
  LogAnalysisTool.BattlePassJumpSourceFlow(JumpSingleData.jumpSource)
  self:ShowBattleProcess(iUINameID, eOrigin, param1, param2)
end

-- Original source @BattlePassModule.lua, lines 211-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:ShowBattleProcessSettlement]
BattlePassModule.ShowBattleProcessSettlement = function(self, iBeginLevel, iUpToLevel, fBeginExp, fUpToExp, iExpSourceType, iExpChgNum)
  if iBeginLevel == nil or iUpToLevel == nil or fBeginExp == nil or fUpToExp == nil or iExpSourceType == nil or iExpChgNum == nil then
    loginfo("[BattlePassModule] ShowBattleProcessSettlement param nil")
    return
  end
  loginfo("[BattlePassModule] ShowBattleProcessSettlement old level", iBeginLevel, "new level", iUpToLevel, "old exp", fBeginExp, "new exp", fUpToExp, "exp total", iExpChgNum)
  if iUpToLevel <= iBeginLevel and fUpToExp <= fBeginExp then
    loginfo("[BattlePassModule] ShowBattleProcessSettlement no growth")
    return false
  end
  if iBeginLevel == 0 then
    loginfo("[BattlePassModule] ShowBattleProcessSettlement begin level 0, show general reward get UI")
    BattlePassLogic.ShowLevelRewardGeneral(iBeginLevel, iUpToLevel)
    return
  end
  Module.Reward:OpenBPSettlementPanel(iBeginLevel, iUpToLevel, fBeginExp, fUpToExp, iExpSourceType, iExpChgNum)
  Server.BattlePassServer:ClearSettleInfoCacheInFront()
  return true
end

-- Original source @BattlePassModule.lua, lines 242-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:ShowSettlementByCacheNoQueue]
BattlePassModule.ShowSettlementByCacheNoQueue = function(self)
  loginfo("[BattlePassModule] ShowSettlementByCacheNoQueue")
  local tCache = Server.BattlePassServer:GetSettleInfoCacheInFront()
  if tCache == nil then
    loginfo("[BattlePassModule] ShowSettlementByCacheNoQueue no cache")
    return false
  end
  local tOldLevel, tNewLevel, tOldExp, tNewExp, tExpGetTotal = Server.BattlePassServer:GetBPSettlementInformationByLevelInfo(tCache.prev_level, tCache.new_level)
  if tOldLevel == nil or tNewLevel == nil or tOldExp == nil or tNewExp == nil or tExpGetTotal == nil then
    loginfo("[BattlePassModule] ShowSettlementByCacheNoQueue param nil")
    Server.BattlePassServer:ClearSettleInfoCacheInFront()
    return false
  end
  loginfo("[BattlePassModule] SettlementCache old level", tOldLevel, "new level", tNewLevel, "old exp", tOldExp, "new exp", tNewExp, "exp total", tExpGetTotal)
  if tNewLevel <= tOldLevel and tNewExp <= tOldExp then
    loginfo("[BattlePassModule] ShowSettlementByCacheNoQueue no growth", "old level", tOldLevel, "tNewLevel", tNewLevel, "tOldExp", tOldExp, "tNewExp", tNewExp)
    Server.BattlePassServer:ClearSettleInfoCacheInFront()
    return false
  end
  if tOldLevel == 0 then
    Server.BattlePassServer:ClearSettleInfoCacheInFront()
    loginfo("[BattlePassModule] ShowSettlementByCacheNoQueue begin with level 0")
    return false
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.BattlePassSettlement, nil, nil, tOldLevel, tNewLevel, tOldExp, tNewExp, 1, tExpGetTotal, true)
  Server.BattlePassServer:ClearSettleInfoCacheInFront()
  return true
end

-- Original source @BattlePassModule.lua, lines 290-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:ShowSettlementByCache]
BattlePassModule.ShowSettlementByCache = function(self)
  loginfo("[BattlePassModule] ShowSettlementByCache")
  local tCache = Server.BattlePassServer:GetSettleInfoCacheInFront()
  if tCache == nil then
    loginfo("[BattlePassModule] ShowSettlementByCache no cache")
    return false
  end
  local tOldLevel, tNewLevel, tOldExp, tNewExp, tExpGetTotal = Server.BattlePassServer:GetBPSettlementInformationByLevelInfo(tCache.prev_level, tCache.new_level)
  if tOldLevel == nil or tNewLevel == nil or tOldExp == nil or tNewExp == nil or tExpGetTotal == nil then
    loginfo("[BattlePassModule] ShowSettlementByCache param nil")
    Server.BattlePassServer:ClearSettleInfoCacheInFront()
    return false
  end
  loginfo("[BattlePassModule] SettlementCache old level", tOldLevel, "new level", tNewLevel, "old exp", tOldExp, "new exp", tNewExp, "exp total", tExpGetTotal)
  if tNewLevel <= tOldLevel and tNewExp <= tOldExp then
    loginfo("[BattlePassModule] ShowSettlementByCache no growth", "old level", tOldLevel, "tNewLevel", tNewLevel, "tOldExp", tOldExp, "tNewExp", tNewExp)
    Server.BattlePassServer:ClearSettleInfoCacheInFront()
    return false
  end
  if tOldLevel == 0 then
    Server.BattlePassServer:ClearSettleInfoCacheInFront()
    loginfo("[BattlePassModule] ShowSettlementByCache begin with level 0")
    return false
  end
  Module.Reward:OpenBPSettlementPanel(tOldLevel, tNewLevel, tOldExp, tNewExp, 1, tExpGetTotal, true)
  Server.BattlePassServer:ClearSettleInfoCacheInFront()
  return true
end

-- Original source @BattlePassModule.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:ClearSettlementByCache]
BattlePassModule.ClearSettlementByCache = function(self)
  Server.BattlePassServer:ClearSettleInfoCacheInFront()
end

-- Original source @BattlePassModule.lua, lines 340-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:CloseBattleProcess]
BattlePassModule.CloseBattleProcess = function(self)
  return BattlePassLogic.CloseBattleProcess()
end

-- Original source @BattlePassModule.lua, lines 344-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:DoSomeThing]
BattlePassModule.DoSomeThing = function(self, ...)
  return BattlePassLogic.DoSomeThingProcess(...)
end

-- Original source @BattlePassModule.lua, lines 352-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnBattlePassShowSettlement]
BattlePassModule.OnBattlePassShowSettlement = function(self, iBeginLevel, iUpToLevel, fBeginExp, fUpToExp, iExpSourceType, iExpChgNum)
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    return
  end
  self:ShowBattleProcessSettlement(iBeginLevel, iUpToLevel, fBeginExp, fUpToExp, iExpSourceType, iExpChgNum)
end

-- Original source @BattlePassModule.lua, lines 363-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnBattlePassInfoUpdate]
BattlePassModule.OnBattlePassInfoUpdate = function(self)
  if Server.BattlePassServer:IsSeasonEnd() then
    return
  end
  local iMainItemID = BattlePassLogic.GetMainFirstShowRewardIDByParam()
  self.Field:SetMainPreCalcFirstInItemID(iMainItemID)

  local function fGetRewardPreItemID()
    local _, tRewardIDSort = Server.BattlePassServer:GetRewardSortedTable(EBattlePassRewardType.Pay)
    for _, tRewardIDSortSingle in pairs(tRewardIDSort) do
      return tRewardIDSortSingle.id
    end
  end

  local iRewardItemID = fGetRewardPreItemID()
  self.Field:SetRewardPreCalcFirstInItemID(iRewardItemID)
  loginfo("BattlePassModule:OnBattlePassInfoUpdate() iMainItemID", iMainItemID, "iRewardItemID", iRewardItemID)
end

-- Original source @BattlePassModule.lua, lines 384-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnStackViewChange]
BattlePassModule.OnStackViewChange = function(self)
  local controller = Facade.UIManager:GetLayerControllerByType(EUILayer.Stack)
  local topStackViewId = controller:GetCurrentViewId()
  if topStackViewId == UIName2ID.BattlePassStack or topStackViewId == UIName2ID.BattlePassBuyLevel or topStackViewId == UIName2ID.BattlePassSpecialGift or topStackViewId == UIName2ID.BattlePassUnlock then
    self.Field:SetStackInBP(true)
    loginfo("BattlePassModule:OnStackViewChange id:", topStackViewId, "is in BP:", true)
  else
    self.Field:SetStackInBP(false)
    self.Field:SetTriggerStackSameSubUIClickProcess(true)
    loginfo("BattlePassModule:OnStackViewChange id:", topStackViewId, "is in BP:", false)
  end
  if topStackViewId == UIName2ID.BattlePassStack or topStackViewId == UIName2ID.BattlePassBuyLevel or topStackViewId == UIName2ID.BattlePassSpecialGift or topStackViewId == UIName2ID.RankingShop or topStackViewId == UIName2ID.BattlePassUnlock then
    self.Field:SetStackShowReward(true)
    logerror("BattlePassModule:OnStackViewChange id:", topStackViewId, "is Show Reward:", true)
  else
    self.Field:SetStackShowReward(false)
    logerror("BattlePassModule:OnStackViewChange id:", topStackViewId, "is Show Reward:", false)
  end
end

-- Original source @BattlePassModule.lua, lines 413-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnBattlePassUnlock]
BattlePassModule.OnBattlePassUnlock = function(self, eType, iLevelBeforeUnlock, eOldType)
  Module.Reward:OpenBPUnlockPanel(eType)
  self:ShowRewardGetByUnlockType(eType, iLevelBeforeUnlock, eOldType)
end

-- Original source @BattlePassModule.lua, lines 422-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnCameraMoveDone]
BattlePassModule.OnCameraMoveDone = function(self)
  loginfo("[BattlePassStack] OnCameraMoveDone")
  if Module.BattlePass.Field:GetIsEnableRewardShowOptmz() then
    self:OnCameraMoveDoneOptmz()
    loginfo("[BattlePassStack] OnCameraMoveDone reward show optmz enabled, call OnCameraMoveDoneOptmz and return")
    return
  end
  Module.BattlePass.Field:SetCameraMoving(false)
  if Module.BattlePass.Field:IsCameraLastMoveProcess() then
    Module.BattlePass.Field:SetCameraLastMoveProcess(false)
    loginfo("[BattlePassStack] OnCameraMoveDone SetCameraLastMoveProcess false")
  else
    loginfo("[BattlePassStack] OnCameraMoveDone last no camera move")
    return
  end
  BattlePassLogic.ShowRewardAfterCameraMoveDone()
end

-- Original source @BattlePassModule.lua, lines 458-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:OnCameraMoveDoneOptmz]
BattlePassModule.OnCameraMoveDoneOptmz = function(self)
  loginfo("[BattlePassStack] OnCameraMoveDoneOptmz start")
  BattlePassShowRewardLogic.OnCameraMoveDone()
end

-- Original source @BattlePassModule.lua, lines 469-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:MakeFakeSettlementNtf]
BattlePassModule.MakeFakeSettlementNtf = function(self)
  Server.BattlePassServer:MakeFakeSettlementNtf()
end

-- Original source @BattlePassModule.lua, lines 474-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:SetVideoPlayedFlag]
BattlePassModule.SetVideoPlayedFlag = function(self, flag)
  Facade.ConfigManager:SetBoolean("BattlePassPlayedVideo", flag)
end

-- Original source @BattlePassModule.lua, lines 478-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:SetBooleanValue]
BattlePassModule.SetBooleanValue = function(self, key, value)
  Facade.ConfigManager:SetBoolean(key, value)
end

-- Original source @BattlePassModule.lua, lines 483-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:ShowRewardGetByUnlockType]
BattlePassModule.ShowRewardGetByUnlockType = function(self, eType, iLevelBeforeUnlock, eOldType)
  local tItemList = {}
  local tSpecialRewardGet = {}
  local tReward = {}
  if eType == BattlePassType.BATTLE_PASS_TYPE_SOL then
    tReward = Server.BattlePassServer:GetRewardSummary(1, iLevelBeforeUnlock, {
      [EBattlePassRewardType.Pay] = 1,
      [EBattlePassRewardType.SOL] = 1
    })
  elseif eType == BattlePassType.BATTLE_PASS_TYPE_MP then
    tReward = Server.BattlePassServer:GetRewardSummary(1, iLevelBeforeUnlock, {
      [EBattlePassRewardType.Pay] = 1,
      [EBattlePassRewardType.MP] = 1
    })
  elseif eType == BattlePassType.BATTLE_PASS_TYPE_UNIVERSAL then
    if eOldType == BattlePassType.BATTLE_PASS_TYPE_BASE then
      tReward = Server.BattlePassServer:GetRewardSummary(1, iLevelBeforeUnlock, {
        [EBattlePassRewardType.Pay] = 1,
        [EBattlePassRewardType.MP] = 1,
        [EBattlePassRewardType.SOL] = 1
      })
    elseif eOldType == BattlePassType.BATTLE_PASS_TYPE_MP then
      tReward = Server.BattlePassServer:GetRewardSummary(1, iLevelBeforeUnlock, {
        [EBattlePassRewardType.SOL] = 1
      })
    elseif eOldType == BattlePassType.BATTLE_PASS_TYPE_SOL then
      tReward = Server.BattlePassServer:GetRewardSummary(1, iLevelBeforeUnlock, {
        [EBattlePassRewardType.MP] = 1
      })
    end
  end
  for iID, iCount in pairs(tReward) do
    local item = {iID = iID, iCount = iCount}
    table.insert(tItemList, item)
  end
  BattlePassLogic.BattlePassOpenReward(tItemList, true, self.Config.Loc.GetReward, true)
end

-- Original source @BattlePassModule.lua, lines 534-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:IsAssetInPack]
BattlePassModule.IsAssetInPack = function(self, sPath)
  local ULuaSubsystem = import("LuaSubsystem").Get()
  local msg = "BattlePassLogic IsAssetInPack check path " .. sPath .. " result " .. tostring(ULuaSubsystem:CheckPathValid(sPath))
  loginfo(msg)
  Module.CommonTips:ShowSimpleTip(msg)
end

-- Original source @BattlePassModule.lua, lines 557-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:ShowReward]
BattlePassModule.ShowReward = function(self, itemId, iUINameID, wtUI)
  return BattlePassLogic.ShowReward(itemId, iUINameID, wtUI)
end

-- Original source @BattlePassModule.lua, lines 560-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:ExitShowReward]
BattlePassModule.ExitShowReward = function(self)
  return BattlePassLogic.ExitShowReward()
end

-- Original source @BattlePassModule.lua, lines 563-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassModule][string:HideShowReward]
BattlePassModule.HideShowReward = function(self)
  return BattlePassLogic.HideShowReward()
end

return BattlePassModule
