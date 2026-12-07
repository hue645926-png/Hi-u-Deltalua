-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpModule.JumpLogic
-- Debug sources: @JumpLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpLogic = {}

-- Original source @JumpLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpLogic][string:JumpMode].<upvalue:log>
JumpLogic.JumpMode = function(...)
  loginfo("[JumpLogic]", ...)
end

-- Original source @JumpLogic.lua, lines 19-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpLogic][string:JumpTo]
JumpLogic.JumpTo = function(moduleName, jumpArgs, jumpCallback, jumpType, backType)
  jumpType = setdefault(jumpType, JumpConfig.EJumpType.KeepModuleSingle)
  backType = setdefault(backType, JumpConfig.EJumpBackType.CloseThisModule)
  JumpConfig.evtJumpTo:Invoke()
  Module.ItemDetail:CloseAllPopUI()
  Module.ItemDetail:CloseAllCacheItemDetailPanelHandle()
  Facade.UIManager:GetLayerControllerByType(EUILayer.Pop):Reset()
  local stackUIController = Facade.UIManager:GetLayerControllerByType(EUILayer.Stack)
  local beginStackDepth = stackUIController:GetStackUICount()
  local uiNavIdList = {}
  local jumpInfo = JumpInfoStruct:NewIns(moduleName, beginStackDepth, uiNavIdList, jumpType, backType)
  local forceNotCloseUI = false
  local bJumpToShop = false
  local bJumpToSandBox = false
  local lastSameJumpInfo = Module.Jump.Field:PopSameJumpInfo(jumpInfo)
  if moduleName == JumpConfig.EJumpToModule.Shop then
    bJumpToShop = true
  elseif moduleName == JumpConfig.EJumpToModule.SandBoxMap then
    bJumpToSandBox = true
  end
  if lastSameJumpInfo then
    local curUINavIdList = lastSameJumpInfo.uiNavIdList
    for _, navId in ipairs(curUINavIdList) do
      if navId == UIName2ID.ShopMainPanel then
        forceNotCloseUI = true
      end
    end
    if forceNotCloseUI then
      local needPopNum = beginStackDepth - lastSameJumpInfo.endStackUIDepth
      log("JumpTo:", moduleName, "need close stack ui num:", needPopNum)
      if needPopNum < 0 then
        log(needPopNum, "JumpLogic.JumpTo pop old ui error, check jump logic")
      else
        Module.Jump.Field:SetIngnoreStackUIPopState(true)
        while 0 < needPopNum do
          stackUIController:PopUI()
          needPopNum = needPopNum - 1
        end
        Module.Jump.Field:SetIngnoreStackUIPopState(false)
      end
    else
      local needPopNum = beginStackDepth - lastSameJumpInfo.beginStackUIDepth
      log("JumpTo:", moduleName, "need close stack ui num:", needPopNum, beginStackDepth, lastSameJumpInfo.beginStackUIDepth)
      if needPopNum < 0 then
        log(needPopNum, "JumpLogic.JumpTo pop old ui error, check jump logic")
      else
        Module.Jump.Field:SetIngnoreStackUIPopState(true)
        while 0 < needPopNum do
          stackUIController:PopUI()
          needPopNum = needPopNum - 1
        end
        Module.Jump.Field:SetIngnoreStackUIPopState(false)
      end
    end
  else
    local targetUIInst
    if bJumpToShop then
      targetUIInst = Facade.UIManager:GetStackUIByUINavId(UIName2ID.ShopMainPanel)
    elseif bJumpToSandBox then
      targetUIInst = Facade.UIManager:GetStackUIByUINavId(UIName2ID.SandBoxMapView)
    end
    if targetUIInst then
      forceNotCloseUI = true
      Module.Jump.Field:SetIngnoreStackUIPopState(true)
      local topJumpInfo = Module.Jump.Field:GetTopInfo()
      while topJumpInfo ~= nil do
        beginStackDepth = stackUIController:GetStackUICount()
        local needPopNum = beginStackDepth - topJumpInfo.beginStackUIDepth
        if needPopNum < 0 then
          log(needPopNum, "JumpLogic.JumpTo pop old ui error, check jump logic")
        else
          while 0 < needPopNum do
            stackUIController:PopUI()
            needPopNum = needPopNum - 1
          end
        end
        Module.Jump.Field:Pop()
        topJumpInfo = Module.Jump.Field:GetTopInfo()
      end
      Module.Jump.Field:SetIngnoreStackUIPopState(false)
    end
    if bJumpToSandBox then
      Module.Jump.Field:SetIngnoreStackUIPopState(true)
      while Facade.UIManager:GetStackUIByUINavId(UIName2ID.SandBoxMapView) ~= nil do
        stackUIController:PopUI()
      end
      Module.Jump.Field:SetIngnoreStackUIPopState(false)
    end
  end
  beginStackDepth = stackUIController:GetStackUICount()
  if jumpCallback then
    if jumpArgs then
      if type(jumpArgs) == "table" then
        uiNavIdList = jumpCallback(table.unpack(jumpArgs))
      else
        uiNavIdList = jumpCallback(jumpArgs)
      end
    else
      uiNavIdList = jumpCallback()
    end
  elseif jumpArgs then
    if type(jumpArgs) == "table" then
      uiNavIdList = Module[moduleName]:Jump(table.unpack(jumpArgs))
    else
      uiNavIdList = Module[moduleName]:Jump(jumpArgs)
    end
  else
    uiNavIdList = Module[moduleName]:Jump()
  end
  if not uiNavIdList or #uiNavIdList == 0 then
    log("jump fail, jump open uiNavIdList is empty")
    return
  end
  if forceNotCloseUI then
    beginStackDepth = beginStackDepth - #uiNavIdList
  end
  jumpInfo = JumpInfoStruct:NewIns(moduleName, beginStackDepth, uiNavIdList, jumpType, backType)
  Module.Jump.Field:PushJumpInfo(jumpInfo)
  log("JumpTo:", moduleName)
end

-- Original source @JumpLogic.lua, lines 166-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpLogic][string:ProcessOnStackUIPop]
JumpLogic.ProcessOnStackUIPop = function(uiNavId, operationType)
  if operationType ~= EStackAction.Pop then
    return
  end
  if Module.Jump.Field:GetIngnoreStackUIPopState() then
    return
  end
  local stackUIController = Facade.UIManager:GetLayerControllerByType(EUILayer.Stack)
  local beginStackDepth = stackUIController:GetStackUICount()
  local topJumpInfo = Module.Jump.Field:GetTopInfo()
  if topJumpInfo and beginStackDepth < topJumpInfo.endStackUIDepth and topJumpInfo.backType == JumpConfig.EJumpBackType.CloseThisModule then
    log("ProcessOnStackUIPop, close jump module:", topJumpInfo.jumpToModule)
    Module.Jump.Field:SetIngnoreStackUIPopState(true)
    local needPopNum = beginStackDepth - topJumpInfo.beginStackUIDepth
    while 0 < needPopNum do
      stackUIController:PopUI()
      needPopNum = needPopNum - 1
    end
    Module.Jump.Field:Pop()
    Module.Jump.Field:SetIngnoreStackUIPopState(false)
  end
  JumpLogic.SpecialProcessOnStackUIPopForWeaponAssembly()
end

-- Original source @JumpLogic.lua, lines 195-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpLogic][string:SpecialProcessOnStackUIPopForWeaponAssembly]
JumpLogic.SpecialProcessOnStackUIPopForWeaponAssembly = function()
end

-- Original source @JumpLogic.lua, lines 198-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpLogic][string:CheckCanJumpByID]
JumpLogic.CheckCanJumpByID = function(jumpID, checkJumpArgs, needTip, needCheck)
  log("JumpLogic.checkcanJumpByID:", jumpID)
  jumpID = tonumber(jumpID)
  needTip = setdefault(needTip, false)
  checkJumpArgs = setdefault(checkJumpArgs, {})
  local cfg = Server.JumpServer:GetJumpConfigById(jumpID)
  if cfg == nil then
    if needTip then
      Module.CommonTips:ShowSimpleTip(Module.Jump.Config.Loc.CantFindJumpCfg)
    end
    log("JumpLogic.checkCanJumpByID, CantFindJumpcfg:", jumpID)
    return false
  end
  if needCheck == true and (cfg.JumpThridEnum == EStoreTab.StaffLottery or cfg.JumpThridEnum == EStoreTab.MandelLottery) and Server.SDKInfoServer:GetShouldBlockBrazilLootBox(true) then
    log("JumpLogic.checkCanJumpByID, BlockBrazilLootBox, JumpThridEnum : ", cfg.JumpThridEnum)
    return false
  end
  if cfg.StartTime > 0 and 0 < cfg.EndTime then
    local startTime = cfg.StartTime
    local endTime = cfg.EndTime
    local curTime = Facade.ClockManager:GetLocalTimestamp()
    if startTime > curTime or endTime < curTime then
      if needTip then
        Module.CommonTips:ShowSimpleTip(Module.Jump.Config.Loc.OutTimeToJump)
      end
      log("JumpLogic.checkcanJumpByID,outTime:", jumpID, startTime, endTime, "curTime:", curTime)
      return false
    end
  end
  local firstEnum = cfg.JumpFirstEnum
  local secondEnum = cfg.JumpSecendEnum
  local thridEnum = cfg.JumpThridEnum
  local fourthEnum = cfg.JumpFourthEnum
  local arr = {}
  if cfg.ExParams ~= "" then
    arr = string.split(cfg.ExParams, ",")
  end

  local function checkModuleSwitcherIsOpen(switchSystemID)
    if Module.ModuleSwitcher:CheckModuleSwitcher(switchSystemID) == EFirstLockResult.Open then
      return true
    end
    return false
  end

  local function checkModuleUnlock(switchModuleID)
    local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(switchModuleID)
    if not moduleUnlockInfo.bIsUnlocked then
      return false
    end
    return true
  end

  local function isNotInSafeZone()
    if (firstEnum == Module.Jump.Config.EJumpFirstEnum.KeepCurrent or firstEnum == Module.Jump.Config.EJumpFirstEnum.KeepCurrentAllPop) and not Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      log("JumpLogic.checkCanJumpByID, isNotInSafeZone:", jumpID)
      return false
    end
    return true
  end

  local function isNotInMP()
    if (firstEnum == Module.Jump.Config.EJumpFirstEnum.KeepCurrent or firstEnum == Module.Jump.Config.EJumpFirstEnum.KeepCurrentAllPop) and Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Lobby then
      log("JumpLogic.checkCanJumpByID, isNotInMP:", jumpID)
      return false
    end
    return true
  end

  local currentStage = Facade.GameFlowManager:GetCurrentGameFlow()
  if firstEnum == Module.Jump.Config.EJumpFirstEnum.SOL or firstEnum == Module.Jump.Config.EJumpFirstEnum.SOLAllPop then
    if not checkModuleSwitcherIsOpen(SwitchSystemID.SwitchSyetemLobbyEntranceSOL) then
      if needTip then
        Module.CommonTips:ShowSimpleTip(Module.Jump.Config.Loc.CantJumpToMode)
      end
      return false
    end
    local solModuelName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
    local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(solModuelName)
    if not checkJumpArgs.bNoShowLoadWindow and not bDownloaded then
      do
        local function fConfirm()
          LiteDownloadManager:DownloadByModuleName(solModuelName)
        end
        
        local mainTitle = StringUtil.SequentialFormat(Module.LitePackage.Config.Loc.ModeResourceDownloadTip, Module.IrisSafeHouse.Config.Loc.IrisModeTitle)
        local showStr = string.format("%.1fMB", LiteDownloadManager:GetRemainderSizeByModuleName(solModuelName) / 1048576)
        local secondTitle = StringUtil.SequentialFormat(Module.LitePackage.Config.Loc.ResourceDownloadDetail, showStr)
        Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLMoneyLimitWindow, nil, nil, mainTitle, secondTitle, false, fConfirm)
        return false
      end
    end
  elseif (firstEnum == Module.Jump.Config.EJumpFirstEnum.MP or firstEnum == Module.Jump.Config.EJumpFirstEnum.MPAllPop) and not checkModuleSwitcherIsOpen(SwitchSystemID.SwitchSyetemLobbyEntranceMP) then
    if needTip then
      Module.CommonTips:ShowSimpleTip(Module.Jump.Config.Loc.CantJumpToMode)
    end
    return false
  elseif (firstEnum == Module.Jump.Config.EJumpFirstEnum.BHD or firstEnum == Module.Jump.Config.EJumpFirstEnum.BHDAllPop) and not checkModuleSwitcherIsOpen(SwitchSystemID.SwitchSystemBHD) then
    if needTip then
      Module.CommonTips:ShowSimpleTip(Module.Jump.Config.Loc.CantJumpToMode)
    end
    return false
  end
  local _CheckCanJump = {
    [Module.Jump.Config.EJumpSecondEnum.Activity] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not checkModuleSwitcherIsOpen(SwitchSystemID.SwitchSyetemActivity) then
        return false, Module.Jump.Config.Loc.CantJumpToModule
      end
      if 0 < #arr and arr[1] then
        log("JumpLogic.checkCanJumpByID ActivityID:", tonumber(arr[1]))
        local ret = Server.ActivityServer:CheckActivityExistsByID(tonumber(arr[1]))
        if not ret then
          return false, Module.Jump.Config.Loc.CantJumpToActivity
        end
        return ret
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.Store] = function(firstEnum, thridEnum, fourthEnum, arr, needCheck)
      if needCheck == true and (cfg.JumpThridEnum == EStoreTab.StaffLottery or cfg.JumpThridEnum == EStoreTab.MandelLottery) and Server.SDKInfoServer:GetShouldBlockBrazilLootBox(true) then
        log("JumpLogic.checkCanJumpByID, BlockBrazilLootBox, JumpThridEnum : ", cfg.JumpThridEnum)
        return false
      end
      if thridEnum == Module.Jump.Config.EJumpStoreThridEnum.Store_DeeplinkCode and 0 < #arr and arr[1] then
        return true
      end
      if not checkModuleSwitcherIsOpen(SwitchSystemID.SwitchSyetemStore) then
        return false, Module.Jump.Config.Loc.CantJumpToModule
      end
      if not checkModuleUnlock(SwitchModuleID.ModuleShop) then
        return false, Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleShop).unlocktips
      end
      if 0 < #arr and arr[1] then
        local ret = Server.StoreServer:CheckStorePropExist(tonumber(arr[1]))
        if not ret then
          log("JumpLogic.checkCanJumpByID, CantJumpToStore:", tonumber(arr[1]))
          return false, Module.Jump.Config.Loc.CantJumpToStore
        end
        return ret
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.BattlePass] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not checkModuleSwitcherIsOpen(SwitchSystemID.SwitchSyetemBattlePass) then
        return false, Module.Jump.Config.Loc.CantJumpToModule
      end
      if not checkModuleUnlock(SwitchModuleID.ModuleBattlePass) then
        return false, Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleBattlePass).unlocktips
      end
      if 2 < #arr and arr[3] then
        local ret = Server.BattlePassServer:IsRewardIDExist(tonumber(arr[3]))
        if not ret then
          return false, Module.Jump.Config.Loc.CantJumpToBP
        end
        return ret
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.Hero] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not checkModuleSwitcherIsOpen(SwitchSystemID.SwitchSystemHeroLobby) then
        return false, Module.Jump.Config.Loc.CantJumpToModule
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.Market] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not checkModuleSwitcherIsOpen(SwitchSystemID.SwitchSystemMarket) then
        return false, Module.Jump.Config.Loc.CantJumpToModule
      end
      if not checkModuleUnlock(SwitchModuleID.ModuleMarket) then
        return false, Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleMarket).unlocktips
      end
      if not isNotInSafeZone() then
        return false, Module.Jump.Config.Loc.CantJumpToMP
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.Rank] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not checkModuleUnlock(SwitchModuleID.ModuleRankSOL) then
        return false, Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleRankSOL).unlocktips
      end
      if not isNotInSafeZone() then
        return false, Module.Jump.Config.Loc.CantJumpToMP
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.SandBoxMap] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not isNotInSafeZone() then
        return false, Module.Jump.Config.Loc.CantJumpToMP
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.MPModeSelect] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not isNotInSafeZone() then
        return false, Module.Jump.Config.Loc.CantJumpToMP
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.Quest] = function(firstEnum, thridEnum, fourthEnum, arr)
      if thridEnum and thridEnum == 1 and arr ~= nil and 0 < #arr then
        local rebirthLine = Server.QuestServer:GetRebirthlineById(arr[1])
        if rebirthLine and rebirthLine:IsLineOpend() then
          return true
        end
        return false, Module.Jump.Config.Loc.QuestLineLockToJump
      end
      if thridEnum and (thridEnum == 2 or thridEnum == 3) and arr ~= nil and 0 < #arr then
        local rebirthLine = Server.QuestServer:GetRebirthlineById(arr[1])
        if rebirthLine and rebirthLine:IsLineOpend() then
          return true
        end
        return false, Module.Jump.Config.Loc.QuestLineLockToJump
      end
      if thridEnum or thridEnum and fourthEnum then
        local lineInfo = Server.QuestServer:GetQuestLineInfoById(thridEnum)
        if thridEnum and lineInfo and not lineInfo:IsLineOpend() then
          return false, Module.Jump.Config.Loc.QuestLineLockToJump
        end
        local questInfo = Server.QuestServer:GetQuestInfoById(fourthEnum)
        if fourthEnum and questInfo and not Server.QuestServer:IsQuestAcceptable(questInfo) then
          return false, Module.Jump.Config.Loc.QuestLockToJump
        end
      end
      if not isNotInSafeZone() then
        return false, Module.Jump.Config.Loc.CantJumpToMP
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.QuestSeason] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not isNotInSafeZone() then
        return false, Module.Jump.Config.Loc.CantJumpToMP
      elseif not checkModuleSwitcherIsOpen(SwitchSystemID.SwitchSystemSeasonTask) then
        return false, Module.Jump.Config.Loc.OutTimeToJump
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.LiveRadio] = function(firstEnum, thridEnum, fourthEnum, arr)
      return Module.LiveRadio:GetIsShowEntrance()
    end,
    [Module.Jump.Config.EJumpSecondEnum.H5LiveRadio] = function(firstEnum, thridEnum, fourthEnum, arr)
      if Module.LiveRadio:GetIsH5ShowEntrance() then
        return true
      end
      return false, Module.CommonTips.Config.Loc.CommingSoon
    end,
    [Module.Jump.Config.EJumpSecondEnum.Tournament] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not isNotInMP() then
        return false, Module.Jump.Config.Loc.CantJumpToSOL
      end
      return Module.Tournament:IsTournamentUnlocked()
    end,
    [Module.Jump.Config.EJumpSecondEnum.Shop] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not isNotInSafeZone() then
        return false, Module.Jump.Config.Loc.CantJumpToMP
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.Gunsmith] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not isNotInMP() then
        return false, Module.Jump.Config.Loc.CantJumpToSOL
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.BlackSite] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not isNotInSafeZone() then
        return false, Module.Jump.Config.Loc.CantJumpToMP
      end
      return true
    end,
    [Module.Jump.Config.EJumpSecondEnum.SOLChallenge] = function(firstEnum, thridEnum, fourthEnum, arr)
      if not isNotInSafeZone() then
        return false, Module.Jump.Config.Loc.CantJumpToMP
      end
      if not Module.LobbySOLChallenge:CheckSOLChallengeOpenTime() then
        return false, Module.Jump.Config.Loc.CantJumpToMode
      end
      return true
    end
  }
  local checkCb = _CheckCanJump[secondEnum]
  if checkCb then
    local result, resultTB = checkCb(firstEnum, thridEnum, fourthEnum, arr, needCheck)
    if not result then
      if needTip and resultTB then
        Module.CommonTips:ShowSimpleTip(resultTB)
      end
      return false
    end
  end
  return true
end

-- Original source @JumpLogic.lua, lines 540-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpLogic][string:JumpByID]
JumpLogic.JumpByID = function(jumpID, jumpArgs, jumpCallback, jumpSource)
  if Server.MatchServer:GetIsMatching() then
    Module.CommonTips:ShowSimpleTip(Module.Social.Config.Loc.InMatching)
    return
  end
  log("JumpLogic JumpByID:", jumpID)
  jumpID = tonumber(jumpID)
  local canJump = JumpLogic.CheckCanJumpByID(jumpID, nil, true)
  if canJump == false then
    log("JumpLogic CheckCanJumpByID: false ", jumpID)
    if jumpCallback then
      jumpCallback(Module.Jump.Config.EJumpResultType.Failed)
    end
    return
  end
  local cfg = Server.JumpServer:GetJumpConfigById(jumpID)
  if cfg == nil then
    log("JumpLogic cfg = nil ", jumpID)
    return
  end
  local jumpSingleData = JumpSingleStruct:NewIns(Module.Jump.Field:GetNextIndex(), cfg, jumpArgs, jumpCallback)
  jumpSingleData.jumpSource = jumpSource
  loginfo("JumpLogic.JumpByID EJumpSourceType = ", jumpSource)
  Module.Jump.Field:PushJumpSingleData(jumpSingleData)
  Module.Jump.Field:SetCurrentJumpIndex(jumpSingleData:GetIndexID())
  if jumpSource == Module.Jump.Config.EJumpSourceType.Activity then
    local activityMainPanel = Module.Activity.Field:GetMainPanel()
    local activityID
    if activityMainPanel then
      activityID = activityMainPanel:GetDisplayActivityID()
    end
    if activityID and activityID ~= 0 then
      local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityID)
      local groupID = activityInfo and activityInfo.tab_belonging
      local sort
      if activityMainPanel and activityMainPanel._GetActivitySortInTab and groupID then
        sort = activityMainPanel:_GetActivitySortInTab(activityID, groupID)
      end
      LogAnalysisTool.DoSendActivityClientReportLog(5, groupID and tostring(groupID) or nil, tostring(activityID), jumpID, nil, nil, sort)
    end
    logwarning("Jump from activity: activity_" .. tostring(activityID) .. " -> " .. tostring(jumpID))
  end
  JumpLogic.JumpMode()
end

-- Original source @JumpLogic.lua, lines 595-763.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpLogic][string:JumpMode]
JumpLogic.JumpMode__L595_763 = function()
  local currentJumpIndex = Module.Jump.Field:GetCurrentJumpIndex()
  local cfg = Module.Jump.Field:GetJumpSingleCfg(currentJumpIndex)
  if cfg == nil then
    logwarning("数值保存有问题 / 不能直接外部模块调用改接口")
    Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
    Module.Jump.Field:SetCurrentJumpIndex(0)
    return
  end
  local firstEnum = cfg.JumpFirstEnum
  local secondEnum = cfg.JumpSecendEnum
  local currentStage = Facade.GameFlowManager:GetCurrentGameFlow()
  if firstEnum == Module.Jump.Config.EJumpFirstEnum.SOL or firstEnum == Module.Jump.Config.EJumpFirstEnum.SOLAllPop or firstEnum == Module.Jump.Config.EJumpFirstEnum.SOLPopToMain then
    if currentStage == EGameFlowStageType.ModeHall then
      log("JumpLogic JumpMode = ModeHall ")
      Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Wait)
      Module.IrisSafeHouse:SetForceEnter3DSafeHouse(false)
      Module.IrisSafeHouse.Config.flowEvtToEnterSafeHouse:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_SOLHall)
    elseif Facade.GameFlowManager:CheckMainFlowSOL(currentStage) then
      if firstEnum == Module.Jump.Config.EJumpFirstEnum.SOLAllPop then
        Facade.UIManager:CloseAllPopUI()
      end
      if firstEnum == Module.Jump.Config.EJumpFirstEnum.SOLPopToMain then
        Module.CommonBar:OnCloseAllPopUIAndStackUI()
        if IsHD() then
          CommonBarHDTabGroupLogic.OnPrimaryTabChanged(1, 2)
        end
      end
      if secondEnum == 0 then
        Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.End)
        Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
        Module.Jump.Field:SetCurrentJumpIndex(0)
      else
        Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Jumping)
        JumpLogic.JumpSub()
      end
    elseif currentStage == EGameFlowStageType.Lobby then
      local function fOnConfim()
        Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Wait)
        
        Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.SOL)
      end
      
      local function fOnCancel()
        Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
        Module.Jump.Field:SetCurrentJumpIndex(0)
      end
      
      Module.CommonTips:ShowConfirmWindow(Module.Jump.Config.Loc.CanMPToSOL, fOnConfim, fOnCancel)
    else
      Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Wait)
      Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.SOL)
    end
  elseif firstEnum == Module.Jump.Config.EJumpFirstEnum.MP or firstEnum == Module.Jump.Config.EJumpFirstEnum.MPAllPop or firstEnum == Module.Jump.Config.EJumpFirstEnum.MPPopToMain then
    if currentStage == EGameFlowStageType.ModeHall then
      Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Wait)
      Module.IrisSafeHouse.Config.flowEvtToEnterLobby:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_BattlefieldHall)
    elseif currentStage == EGameFlowStageType.Lobby then
      if firstEnum == Module.Jump.Config.EJumpFirstEnum.MPAllPop then
        Facade.UIManager:CloseAllPopUI()
      end
      if firstEnum == Module.Jump.Config.EJumpFirstEnum.MPPopToMain then
        Module.CommonBar:OnCloseAllPopUIAndStackUI()
        if IsHD() then
          CommonBarHDTabGroupLogic.OnPrimaryTabChanged(1, 2)
        end
      end
      if secondEnum == 0 then
        Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.End)
        Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
        Module.Jump.Field:SetCurrentJumpIndex(0)
      else
        Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Jumping)
        JumpLogic.JumpSub()
      end
    elseif Facade.GameFlowManager:CheckMainFlowSOL(currentStage) then
      local function fOnConfim()
        Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Wait)
        
        Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.MP)
      end
      
      local function fOnCancel()
        Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
        Module.Jump.Field:SetCurrentJumpIndex(0)
      end
      
      Module.CommonTips:ShowConfirmWindow(Module.Jump.Config.Loc.CanSOLToMP, fOnConfim, fOnCancel)
    else
      Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Wait)
      Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.MP)
    end
  elseif firstEnum == Module.Jump.Config.EJumpFirstEnum.BHD or firstEnum == Module.Jump.Config.EJumpFirstEnum.BHDAllPop then
    if currentStage == EGameFlowStageType.ModeHall then
      Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Wait)
      Module.IrisSafeHouse:EnterBHDHallFlow()
    elseif currentStage == EGameFlowStageType.LobbyBHD then
      if firstEnum == Module.Jump.Config.EJumpFirstEnum.BHDAllPop then
        Facade.UIManager:CloseAllPopUI()
        Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.JumpSingleStage)
      end
      if secondEnum == 0 then
        Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.End)
        Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
        Module.Jump.Field:SetCurrentJumpIndex(0)
      else
        Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Jumping)
        JumpLogic.JumpSub()
      end
    elseif currentStage == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(currentStage) then
      local function fOnConfim()
        Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Wait)
        
        Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.BHD)
      end
      
      local function fOnCancel()
        Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
        Module.Jump.Field:SetCurrentJumpIndex(0)
      end
      
      local title = Module.Jump.Config.Loc.CanSOLToBHD
      if currentStage == EGameFlowStageType.Lobby then
        title = Module.Jump.Config.Loc.CanMPToBHD
      end
      Module.CommonTips:ShowConfirmWindow(title, fOnConfim, fOnCancel)
    else
      Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Wait)
      Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.BHD)
    end
  elseif firstEnum == Module.Jump.Config.EJumpFirstEnum.KeepCurrent or firstEnum == Module.Jump.Config.EJumpFirstEnum.KeepCurrentAllPop or firstEnum == Module.Jump.Config.EJumpFirstEnum.SOL and Facade.GameFlowManager:CheckMainFlowSOL(currentStage) or firstEnum == Module.Jump.Config.EJumpFirstEnum.MP and currentStage == EGameFlowStageType.Lobby or firstEnum == Module.Jump.Config.EJumpFirstEnum.BHD and currentStage == EGameFlowStageType.LobbyBHD then
    if firstEnum == Module.Jump.Config.EJumpFirstEnum.KeepCurrentAllPop then
      Facade.UIManager:CloseAllPopUI()
      Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.JumpSingleStage)
    end
    log("JumpLogic JumpMode = KeepCurrent ")
    Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Jumping)
    JumpLogic.JumpSub()
  elseif firstEnum == Module.Jump.Config.EJumpFirstEnum.Url then
    Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.End)
    if cfg.ExParams and string.len(cfg.ExParams) > 0 then
      local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
      local Json = JsonFactory.createJson()
      local urlData = Json.decode(cfg.ExParams, 1)
      if urlData and urlData.url then
        Module.GCloudSDK:OpenUrl(urlData.url, nil, nil, nil, nil, nil, urlData)
      end
    end
    Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
    Module.Jump.Field:SetCurrentJumpIndex(0)
  end
end

-- Original source @JumpLogic.lua, lines 765-1213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpLogic][string:JumpSub]
JumpLogic.JumpSub = function()
  local currentJumpIndex = Module.Jump.Field:GetCurrentJumpIndex()
  local cfg = Module.Jump.Field:GetJumpSingleCfg(currentJumpIndex)
  if cfg == nil then
    logwarning("数值保存有问题 / 不能直接外部模块调用改接口")
    Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
    Module.Jump.Field:SetCurrentJumpIndex(0)
    return
  end
  local data = Module.Jump.Field:GetCurrentJumpSingleData(currentJumpIndex)
  local firstEnum = cfg.JumpFirstEnum
  local secondEnum = cfg.JumpSecendEnum
  local thridEnum = cfg.JumpThridEnum
  local fourthEnum = cfg.JumpFourthEnum
  local jumpSource = data.jumpSource
  local arr = {}
  local jumpArgs = data:GetJumpArgs()
  if jumpArgs then
    if type(jumpArgs) == "table" then
      for _, arg in pairs(jumpArgs) do
        table.insert(arr, arg)
      end
    else
      table.insert(arr, jumpArgs)
    end
  elseif cfg.ExParams ~= "" then
    arr = string.split(cfg.ExParams, ",")
  end
  local result = Module.Jump.Config.EJumpResultType.Failed
  local _JumpSubCallback = {
    [Module.Jump.Config.EJumpSecondEnum.Activity] = function(thirdEnum, fourthEnum, arr)
      local targetActivityGroupID = thirdEnum
      local targetActivityID = arr[1] and tonumber(arr[1]) or nil
      log("JumpLogic._JumpSubCallback ActivityID:", targetActivityID)
      local leavingWay = 0
      if jumpSource == Module.Jump.Config.EJumpSourceType.LobbyBanner then
        leavingWay = 3
      elseif jumpSource == Module.Jump.Config.EJumpSourceType.Poster then
        leavingWay = 4
      end
      if targetActivityID then
        targetActivityGroupID = nil
        if ActivityLogic.IsActivityIDStackUI(targetActivityID) then
          ActivityLogic.OpenStackUIActivity(targetActivityID)
          return Module.Jump.Config.EJumpResultType.Success
        end
        Module.Activity:ShowActivityPanel(targetActivityGroupID, targetActivityID, true, nil, leavingWay)
        return Module.Jump.Config.EJumpResultType.Success
      else
        if targetActivityGroupID == 0 then
          targetActivityGroupID = nil
        end
        targetActivityID = nil
        return Module.Jump.Config.EJumpResultType.Success
      end
    end,
    [Module.Jump.Config.EJumpSecondEnum.Store] = function(thridEnum, fourthEnum, arr)
      if (thridEnum == EStoreTab.StaffLottery or thridEnum == EStoreTab.MandelLottery) and Server.SDKInfoServer:GetShouldBlockBrazilLootBox(true) then
        return
      end
      if thridEnum == Module.Jump.Config.EJumpStoreThridEnum.Store_DeeplinkCode and 0 < #arr and arr[1] then
        Module.Store:ShowStoreRechargeCreatorPanel(arr[1])
        return Module.Jump.Config.EJumpResultType.Success
      end
      if thridEnum == 0 then
        loginfo("JumpLogic.JumpSub EJumpSourceType = ", jumpSource)
        Module.Store:ShowMainPanel(EStoreTab.Recommend, 0, jumpSource)
        return Module.Jump.Config.EJumpResultType.Success
      else
        local id = 0
        if 0 < thridEnum and fourthEnum == 0 and 0 < #arr and arr[1] then
          id = tonumber(arr[1])
        elseif 0 < fourthEnum then
          id = fourthEnum
        end
        loginfo("JumpLogic.JumpSub EJumpSourceType = ", jumpSource)
        Module.Store:ShowMainPanel(thridEnum, id, jumpSource)
        return Module.Jump.Config.EJumpResultType.Success
      end
    end,
    [Module.Jump.Config.EJumpSecondEnum.BattlePass] = function(thridEnum, fourthEnum, arr)
      if thridEnum == 0 and #arr <= 0 then
        Module.BattlePass:ShowBattleProcessByJump(UIName2ID.BattlePassMain)
        return Module.Jump.Config.EJumpResultType.Success
      else
        local uiNameID = UIName2ID.BattlePassMain
        if thridEnum == Module.Jump.Config.EJumpBattlePassThridEnum.BattlePass_MainTitle then
          uiNameID = UIName2ID.BattlePassMain
        elseif thridEnum == Module.Jump.Config.EJumpBattlePassThridEnum.BattlePass_MainTitle then
          uiNameID = UIName2ID.BattlePassBranch
        elseif thridEnum == Module.Jump.Config.EJumpBattlePassThridEnum.BattlePass_MainTitle then
          uiNameID = UIName2ID.BattlePassReward
        end
        local param1, param2
        if fourthEnum == 0 and 0 < #arr then
          param1 = arr[1] and tonumber(arr[1]) or nil
          param2 = arr[2] and tonumber(arr[2]) or nil
        end
        Module.BattlePass:ShowBattleProcessByJump(UIName2ID.BattlePassMain, Module.BattlePass.Field.eBPOriginType.None, param1, param2)
        return Module.Jump.Config.EJumpResultType.Success
      end
    end,
    [Module.Jump.Config.EJumpSecondEnum.Hero] = function(thridEnum, fourthEnum, arr)
      if thridEnum == 0 and #arr <= 0 then
        Module.Hero:ShowHeroMainPanel()
        return Module.Jump.Config.EJumpResultType.Success
      else
        if thridEnum == 0 and 0 < #arr and arr[1] then
          if fourthEnum == Module.Jump.Config.EJumpHeroFourthEnum.Hero_OperatorFiles then
            Module.Hero:ShowHeroFilePanel(tonumber(arr[1]), nil)
            return Module.Jump.Config.EJumpResultType.Success
          end
          if fourthEnum == Module.Jump.Config.EJumpHeroFourthEnum.Hero_Recruitment then
            Module.Hero.ShowHeroRecruitmentPanel(nil, nil, tonumber(arr[1]))
            return Module.Jump.Config.EJumpResultType.Success
          end
          if fourthEnum == Module.Jump.Config.EJumpHeroFourthEnum.Hero_MysticalItem then
            Module.Hero.ShowHeroMysticalItemPanel(nil, nil, tonumber(arr[1]))
            return Module.Jump.Config.EJumpResultType.Success
          end
        end
        return Module.Jump.Config.EJumpResultType.Failed
      end
    end,
    [Module.Jump.Config.EJumpSecondEnum.Market] = function(thridEnum, fourthEnum, arr)
      local currentStage = Facade.GameFlowManager:GetCurrentGameFlow()
      if Facade.GameFlowManager:CheckMainFlowSOL(currentStage) then
        Module.Market:ShowMainPanel(0 < thridEnum and thridEnum or nil)
        return Module.Jump.Config.EJumpResultType.Success
      end
      return Module.Jump.Config.EJumpResultType.Failed
    end,
    [Module.Jump.Config.EJumpSecondEnum.Rank] = function(thridEnum, fourthEnum, arr)
      local currentStage = Facade.GameFlowManager:GetCurrentGameFlow()
      if Facade.GameFlowManager:CheckMainFlowSOL(currentStage) then
        if thridEnum == 0 and #arr <= 0 then
          Module.Ranking:ShowMainPanel()
          return Module.Jump.Config.EJumpResultType.Success
        elseif thridEnum == Module.Jump.Config.EJumpRankThridEnum.Rank_Reward then
          local majorLevel
          if fourthEnum == 0 and 0 < #arr and arr[1] then
            majorLevel = tonumber(arr[1])
          end
          Module.Ranking:ShowRankRewardPanel(majorLevel)
          return Module.Jump.Config.EJumpResultType.Success
        else
          Module.Ranking:ShowMainPanel()
          return Module.Jump.Config.EJumpResultType.Success
        end
      end
      return Module.Jump.Config.EJumpResultType.Failed
    end,
    [Module.Jump.Config.EJumpSecondEnum.SandBoxMap] = function(thridEnum, fourthEnum, arr)
      local currentStage = Facade.GameFlowManager:GetCurrentGameFlow()
      if REGION_OVERSEAS then
        logerror("[OS_SOLJump_DG] JumpSub->SandBoxMap stage=", tostring(currentStage), "mainFlowSOL=", tostring(Facade.GameFlowManager:CheckMainFlowSOL(currentStage)), "arr1=", tostring(arr and arr[1]))
      end
      if Facade.GameFlowManager:CheckMainFlowSOL(currentStage) then
        local hasExist = false
        if arr[1] then
          if Module.GameMode:CheckMapIdIsSOLChallenge(tonumber(arr[1])) then
            hasExist = true
          else
            local worldEntranceTable = Facade.TableManager:GetTable("WorldEntranceConfig")
            for _, cfg in pairs(worldEntranceTable) do
              if Server.GameModeServer:CheckMapIDByEntranceId(cfg.EntranceIdx, arr[1] and tonumber(arr[1]) or nil) then
                hasExist = true
              end
            end
          end
        end
        local bIsBoss = false
        if thridEnum and thridEnum == Module.Jump.Config.EJumpSandBoxMapThridEnum.Boss then
          bIsBoss = true
        end
        if hasExist then
          Module.SandBoxMap:Jump(arr[1] and tonumber(arr[1]) or nil, bIsBoss)
        else
          Module.SandBoxMap:Jump(nil, bIsBoss)
        end
        return Module.Jump.Config.EJumpResultType.Success
      end
      return Module.Jump.Config.EJumpResultType.Failed
    end,
    [Module.Jump.Config.EJumpSecondEnum.MPModeSelect] = function(thridEnum, fourthEnum, arr)
      local currentStage = Facade.GameFlowManager:GetCurrentGameFlow()
      if currentStage == EGameFlowStageType.Lobby then
        if thridEnum == 0 and arr[1] then
          Module.BattlefieldEntry:ChangeTDMMapGroup(tonumber(arr[1]))
        else
          Module.BattlefieldEntry:OpenModeSelector()
        end
        return Module.Jump.Config.EJumpResultType.Success
      end
      return Module.Jump.Config.EJumpResultType.Failed
    end,
    [Module.Jump.Config.EJumpSecondEnum.Quest] = function(thridEnum, fourthEnum, arr)
      if thridEnum and thridEnum == 1 and arr ~= nil and 0 < #arr then
        local rebirthLine = Server.QuestServer:GetRebirthlineById(arr[1])
        if rebirthLine then
          Module.Quest:OpenRebirthPrerequestMain(rebirthLine)
          return Module.Jump.Config.EJumpResultType.Success
        end
      end
      if thridEnum and (thridEnum == 2 or thridEnum == 3) and arr ~= nil and 0 < #arr then
        local questInfo
        if arr[2] then
          questInfo = Server.QuestServer:GetQuestInfoById(arr[2])
        end
        Module.Quest:OpenRebirthChallengeDetail(arr[1], questInfo, thridEnum == 2)
        return Module.Jump.Config.EJumpResultType.Success
      end
      if thridEnum or thridEnum and fourthEnum then
        local lineInfo = Server.QuestServer:GetQuestLineInfoById(thridEnum)
        local questInfo = Server.QuestServer:GetQuestInfoById(fourthEnum)
        if arr ~= nil and 0 < #arr then
          questInfo = Server.QuestServer:GetQuestInfoById(arr[1])
        end
        if lineInfo then
          Module.Quest:SetToDetailFromSource(Module.Quest.Config.EEnterToDetailType.Jump)
          Module.Quest:OpenSOLQuestDetailView(lineInfo, questInfo)
        elseif IsHD() then
          Module.Quest:OpenSOLQuestMainPanel()
        else
          Module.Shop:OpenChooseDepartmentView()
        end
        return Module.Jump.Config.EJumpResultType.Success
      end
      return Module.Jump.Config.EJumpResultType.Failed
    end,
    [Module.Jump.Config.EJumpSecondEnum.QuestSeason] = function(thridEnum, fourthEnum, arr)
      local seasonLineInfo = Server.QuestServer:GetCurrentSeasonLine()
      if not (seasonLineInfo ~= nil and seasonLineInfo:IsSeasonLineOpen()) or thridEnum == nil then
        if IsHD() then
          Module.Quest:OpenSeasonMainPanel()
        else
          Module.Shop:OpenChooseDepartmentView(EDepartmentType.QuestSeason)
        end
        return Module.Jump.Config.EJumpResultType.Failed
      end
      if thridEnum and thridEnum == 0 then
        if IsHD() then
          Module.Quest:OpenSeasonMainPanel()
        else
          Module.Shop:OpenChooseDepartmentView(EDepartmentType.QuestSeason)
        end
        return Module.Jump.Config.EJumpResultType.Success
      end
      if thridEnum == Module.Jump.Config.EJumpQuestSeasonThridEnum.SeasonPlan then
        local questID = arr[1]
        local stageID = seasonLineInfo:GetStageIDByQuestID(questID)
        if seasonLineInfo and 0 < stageID then
          Module.Quest:OpenSeasonListPanel(seasonLineInfo, stageID, questID)
        elseif IsHD() then
          Module.Quest:OpenSeasonMainPanel()
        else
          Module.Shop:OpenChooseDepartmentView(EDepartmentType.QuestSeason)
        end
        return Module.Jump.Config.EJumpResultType.Success
      end
      if thridEnum == Module.Jump.Config.EJumpQuestSeasonThridEnum.Collector then
        Module.Quest:OpenQuestSeasonCollector()
        return Module.Jump.Config.EJumpResultType.Success
      end
      if thridEnum == Module.Jump.Config.EJumpQuestSeasonThridEnum.Fact then
        if arr ~= nil and 0 < #arr then
          local questId = arr[1]
          local questInfo = Server.QuestServer:GetQuestInfoById(questId)
          local factId = Server.QuestServer._questFactData:GetFactQuestIDByQuestID(questId)
          if 0 < factId and 0 >= Server.QuestServer._questFactData:GetRemainToAcceptTime(factId) then
            Module.Quest:OpenSeasonFactDetail(factId, questInfo)
          else
            Module.Quest:OpenQuestSeasonFact()
            return Module.Jump.Config.EJumpResultType.Failed
          end
        else
          Module.Quest:OpenQuestSeasonFact()
          return Module.Jump.Config.EJumpResultType.Success
        end
      end
    end,
    [Module.Jump.Config.EJumpSecondEnum.SOLSandBoxMapOrMPModeSelect] = function(thridEnum, fourthEnum, arr)
      local currentStage = Facade.GameFlowManager:GetCurrentGameFlow()
      if REGION_OVERSEAS then
        logerror("[OS_SOLJump_DG] JumpSub->SOLSandBoxMapOrMPModeSelect stage=", tostring(currentStage), "mainFlowSOL=", tostring(Facade.GameFlowManager:CheckMainFlowSOL(currentStage)), "arr1=", tostring(arr and arr[1]))
      end
      if Facade.GameFlowManager:CheckMainFlowSOL(currentStage) then
        if arr[1] then
          local worldEntranceTable = Facade.TableManager:GetTable("WorldEntranceConfig")
          local hasExist = false
          for _, cfg in pairs(worldEntranceTable) do
            if Server.GameModeServer:CheckMapIDByEntranceId(cfg.EntranceIdx, arr[1] and tonumber(arr[1]) or nil) then
              hasExist = true
            end
          end
        end
        if hasExist then
          Module.SandBoxMap:Jump(arr[1] and tonumber(arr[1]) or nil)
        else
          Module.SandBoxMap:Jump()
        end
        return Module.Jump.Config.EJumpResultType.Success
      elseif currentStage == EGameFlowStageType.Lobby then
        if thridEnum == 0 and arr[1] then
          Module.BattlefieldEntry:ChangeTDMMapGroup(tonumber(arr[1]))
        else
          Module.BattlefieldEntry:OpenModeSelector()
        end
        return Module.Jump.Config.EJumpResultType.Success
      end
      return Module.Jump.Config.EJumpResultType.Failed
    end,
    [Module.Jump.Config.EJumpSecondEnum.LiveRadio] = function(thridEnum, fourthEnum, arr)
      Module.LiveRadio:ShowMainPanel()
      return Module.Jump.Config.EJumpResultType.Success
    end,
    [Module.Jump.Config.EJumpSecondEnum.H5LiveRadio] = function(thridEnum, fourthEnum, arr)
      if Module.LiveRadio:GetIsH5ShowEntrance() then
        Module.LiveRadio:OnOpenUrl(cfg.JumpId)
        return Module.Jump.Config.EJumpResultType.Success
      end
      Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.CommingSoon)
      return Module.Jump.Config.EJumpResultType.Failed
    end,
    [Module.Jump.Config.EJumpSecondEnum.Tournament] = function(thridEnum, fourthEnum, arr)
      Module.Tournament:ShowMainPanel(nil, arr[1] and tonumber(arr[1]))
      return Module.Jump.Config.EJumpResultType.Success
    end,
    [Module.Jump.Config.EJumpSecondEnum.Shop] = function(thridEnum, fourthEnum, arr)
      if arr[1] then
        Module.Shop:JumpToShopItemViewByExchangeId(tonumber(arr[1]), nil, false)
        return Module.Jump.Config.EJumpResultType.Success
      end
      return Module.Jump.Config.EJumpResultType.Failed
    end,
    [Module.Jump.Config.EJumpSecondEnum.Armory] = function(thridEnum, fourthEnum, arr)
      Module.Armory:OpenArmoryWindow(arr[1] and tonumber(arr[1]) or nil, arr[2] and tonumber(arr[2]) or nil)
      return Module.Jump.Config.EJumpResultType.Success
    end,
    [Module.Jump.Config.EJumpSecondEnum.Gunsmith] = function(thridEnum, fourthEnum, arr)
      local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
      local uiParam = GunsmithUIParam.Default()
      uiParam:SetGroupID(ESlotGroup.Player)
      Module.Gunsmith:OpenInspectorMainUI(uiParam)
      return Module.Jump.Config.EJumpResultType.Success
    end,
    [Module.Jump.Config.EJumpSecondEnum.BlackSite] = function(thridEnum, fourthEnum, arr)
      if thridEnum == Module.Jump.Config.EJumpBlackSiteThridEnum.BlackSite_Equipment then
        Module.BlackSite:Jump(arr[1] and tonumber(arr[1]) or nil, true, true)
      end
      if thridEnum == Module.Jump.Config.EJumpBlackSiteThridEnum.BlackSite_Formula then
        Module.BlackSite:Jump(arr[1] and tonumber(arr[1]) or nil, nil, true)
      end
      return Module.Jump.Config.EJumpResultType.Success
    end,
    [Module.Jump.Config.EJumpSecondEnum.VideoInspect] = function(thridEnum, fourthEnum, arr)
      Module.VideoInspect:ShowVideoInspectPanel()
      return Module.Jump.Config.EJumpResultType.Success
    end,
    [Module.Jump.Config.EJumpSecondEnum.Feedback] = function(thridEnum, fourthEnum, arr)
      Module.FeedBack:ShowMainPanel()
      return Module.Jump.Config.EJumpResultType.Success
    end,
    [Module.Jump.Config.EJumpSecondEnum.SOLChallenge] = function(thridEnum, fourthEnum, arr)
      Module.LobbySOLChallenge:OpenSOLChallengeReward()
      return Module.Jump.Config.EJumpResultType.Success
    end
  }
  local jumpSubCb = _JumpSubCallback[secondEnum]
  if jumpSubCb then
    result = jumpSubCb(thridEnum, fourthEnum, arr)
  else
    result = Module.Jump.Config.EJumpResultType.Success
  end
  Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.End)
  if data._jumpCallback then
    data._jumpCallback(result)
  end
  if result == Module.Jump.Config.EJumpResultType.Failed then
  end
  Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
  Module.Jump.Field:SetCurrentJumpIndex(0)
end

-- Original source @JumpLogic.lua, lines 1215-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpLogic][string:JumpModeSucess]
JumpLogic.JumpModeSucess = function()
  local currentJumpIndex = Module.Jump.Field:GetCurrentJumpIndex()
  local data = Module.Jump.Field:GetCurrentJumpSingleData(currentJumpIndex)
  local bWaitGuide = Module.Guide:IsGuidingOrWaitGuide()
  if REGION_OVERSEAS then
    logerror("[OS_SOLJump_DG] JumpModeSucess idx=", currentJumpIndex, "dataValid=", tostring(data ~= nil), "inWait=", tostring(data and data:InWaitStage() or false), "waitGuide=", tostring(bWaitGuide), "stage=", tostring(Facade.GameFlowManager:GetCurrentGameFlow()))
  end
  if data and data:InWaitStage() and not bWaitGuide then
    JumpLogic._osJumpModeRetry = nil
    if REGION_OVERSEAS then
      logerror("[OS_SOLJump_DG] JumpModeSucess PROCEED -> JumpSub idx=", currentJumpIndex)
    end
    Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.Jumping)
    JumpLogic.JumpSub()
  else
    if REGION_OVERSEAS and data and data:InWaitStage() and bWaitGuide then
      JumpLogic._osJumpModeRetry = (JumpLogic._osJumpModeRetry or 0) + 1
      if JumpLogic._osJumpModeRetry <= 10 then
        logerror("[OS_SOLJump_DG] JumpModeSucess defer by guide, retry=", JumpLogic._osJumpModeRetry)
        Timer.DelayCall(1, function()
          JumpLogic.JumpModeSucess()
        end)
        return
      end
      logerror("[OS_SOLJump_DG] JumpModeSucess give up after 10 retries (guide still blocking), drop idx=", currentJumpIndex)
    elseif REGION_OVERSEAS then
      logerror("[OS_SOLJump_DG] JumpModeSucess DROP idx=", currentJumpIndex, "dataValid=", tostring(data ~= nil), "inWait=", tostring(data and data:InWaitStage() or false), "waitGuide=", tostring(bWaitGuide))
    end
    JumpLogic._osJumpModeRetry = nil
    Module.Jump.Field:SetJumpSingleStage(currentJumpIndex, Module.Jump.Config.EJumpSingleStage.End)
    Module.Jump.Field:ClearJumpSingle(currentJumpIndex)
    Module.Jump.Field:SetCurrentJumpIndex(0)
  end
end

return JumpLogic
