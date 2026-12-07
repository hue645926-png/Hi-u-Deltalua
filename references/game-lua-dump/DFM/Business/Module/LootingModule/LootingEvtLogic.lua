-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.LootingEvtLogic
-- Debug sources: @LootingEvtLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingEvtLogic = {}

-- Original source @LootingEvtLogic.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_InitWishItemInfos].<upvalue:GetInGameController>
LootingEvtLogic.InitWishItemInfos = function()
  return InGameController:Get()
end

-- Original source @LootingEvtLogic.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:CheckAndUpdateOBLootState].<upvalue:getField>
LootingEvtLogic.CheckAndUpdateOBLootState = function()
  return Module.Looting.Field
end

-- Original source @LootingEvtLogic.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnNotifyLootSearchInfo].<upvalue:log>
LootingEvtLogic.OnNotifyLootSearchInfo = function(...)
  loginfo("LootingEvtLogic", ...)
end

-- Original source @LootingEvtLogic.lua, lines 65-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:BindSpectateEvents]
LootingEvtLogic.BindSpectateEvents = function()
  if LootingEvtLogic.bHasBindSpectateEvents then
    return
  end
  logerror("LootingEvtLogic.BindSpectateEvents")
  LootingEvtLogic.bHasBindSpectateEvents = true
  local gameInst = GetGameInstance()
  UGPGameplayDelegates.Get(gameInst).OnSpectateStatusChanged:Add(LootingEvtLogic.OnSpectateStatusChanged)
  UDFMGameplayGlobalDelegates.Get(gameInst).OBOnRepInventoryRepData:Add(LootingEvtLogic.OB_OnRep_InventoryRepData)
  UDFMGameplayGlobalDelegates.Get(gameInst).OBOnRepInventoryItemArray:Add(LootingEvtLogic.OB_OnRep_InventoryItemArray)
  UDFMGameplayGlobalDelegates.Get(gameInst).OBOnRepPlayerUin:Add(LootingEvtLogic.OB_OnRep_PlayerUin)
  UDFMGameplayGlobalDelegates.Get(gameInst).OBOnRepLootingObj:Add(LootingEvtLogic.OB_OnRep_LootingObj)
  UDFMGameplayGlobalDelegates.Get(gameInst).OBOnRepbIsOpenBag:Add(LootingEvtLogic.OB_OnRep_bIsOpenBag)
end

-- Original source @LootingEvtLogic.lua, lines 80-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:UnBindSpectateEvents]
LootingEvtLogic.UnBindSpectateEvents = function()
  if not LootingEvtLogic.bHasBindSpectateEvents then
    return
  end
  logerror("LootingEvtLogic.UnBindSpectateEvents")
  LootingEvtLogic.bHasBindSpectateEvents = false
  local gameInst = GetGameInstance()
  UGPGameplayDelegates.Get(gameInst).OnSpectateStatusChanged:Remove(LootingEvtLogic.OnSpectateStatusChanged)
  UDFMGameplayGlobalDelegates.Get(gameInst).OBOnRepInventoryRepData:Remove(LootingEvtLogic.OB_OnRep_InventoryRepData)
  UDFMGameplayGlobalDelegates.Get(gameInst).OBOnRepInventoryItemArray:Remove(LootingEvtLogic.OB_OnRep_InventoryItemArray)
  UDFMGameplayGlobalDelegates.Get(gameInst).OBOnRepPlayerUin:Remove(LootingEvtLogic.OB_OnRep_PlayerUin)
  UDFMGameplayGlobalDelegates.Get(gameInst).OBOnRepLootingObj:Remove(LootingEvtLogic.OB_OnRep_LootingObj)
  UDFMGameplayGlobalDelegates.Get(gameInst).OBOnRepbIsOpenBag:Remove(LootingEvtLogic.OB_OnRep_bIsOpenBag)
end

-- Original source @LootingEvtLogic.lua, lines 95-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:BindLuaEvents]
LootingEvtLogic.BindLuaEvents = function()
  if LootingEvtLogic.bHasBindEvents then
    return
  end
  logerror("LootingEvtLogic.BindLuaEvents")
  LootingEvtLogic.bHasBindEvents = true
  LootingSearchLogic.BindLuaEvents()
  CommonWidgetConfig.Events.evtItemClicked:AddListener(LootingEvtLogic._OnItemClicked)
  CommonWidgetConfig.Events.evtItemDoubleClicked:AddListener(LootingEvtLogic._OnItemDoubleClicked)
  CommonWidgetConfig.Events.evtItemClickedRight:AddListener(LootingEvtLogic._OnItemClickedRight)
  Module.Looting.Config.Events.evtOnSlotClicked:AddListener(LootingEvtLogic._OnSlotClicked)
  Module.Looting.Config.Events.evtOnSlotDoubleClicked:AddListener(LootingEvtLogic._OnItemDoubleClicked)
  Module.ItemDetail.Config.evtItemDetailPanelClosed:AddListener(LootingEvtLogic._OnItemDetailPanelClosed)
  LuaGlobalEvents.evtInGameControllerInited:AddListener(LootingEvtLogic._OnGPLogicInit)
  Server.LootingServer.Events.evtSmallBag2BigBag:AddListener(LootingEvtLogic._OnSwitchBagWarning)
  Server.LootingServer.Events.evtPlayerItemsFetched:AddListener(LootingEvtLogic._OnPlayerItemsFetched)
  Server.LootingServer.Events.evtLootingItemMove:AddListener(LootingEvtLogic._OnLootingItemMove)
  ULuaSubsystem.Get().OnLuaClientSeamlessTravelEnd:Add(LootingEvtLogic._InitWishItemInfos)
  Server.InventoryServer.Events.evtItemMarkStatusChanged:AddListener(LootingEvtLogic._InitWishItemInfos)
  local gameInst = GetGameInstance()
  UDFMGameHudDelegates.Get(gameInst).OnHandleSettlementHUD:Add(LootingEvtLogic._OnCloseItemHUD)
  UGPGameplayGlobalDelegates.Get(gameInst).OnHUDHealthDamaged:Add(LootingEvtLogic._OnHUDHealthDamaged)
  if Facade.GameFlowManager:IsUseNewHUDFramework() then
    if not LootingEvtLogic._onHudStateChangedDelegate then
      local newHudManager = Facade.GameFlowManager:GetNewHUDManager(true)
      if isvalid(newHudManager) then
        logerror("LootingEvtLogic.BindLuaEvents Bind OnHUDStateChanged", newHudManager)
        LootingEvtLogic._onHudStateChangedDelegate = newHudManager.OnHUDStateChanged:Add(LootingEvtLogic._OnHudStateChanged)
      else
        logerror("LootingEvtLogic.BindLuaEvents unable to get NewHudManager")
      end
    end
  else
    local hudLayerController = Facade.UIManager:GetHUDLayerController()
    hudLayerController.evtOnHUDStateChanged:AddListener(LootingEvtLogic._OnHudStateChanged)
  end
  UDFMGameplayGlobalDelegates.Get(gameInst).OnFastEquipResult:Add(LootingEvtLogic._OnFastEquipResult)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnFastEquipSuccess:Add(LootingEvtLogic._OnFastEquipSuccess)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnItemMoveResult:Add(LootingEvtLogic._OnItemMoveResult)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGameWaitingListInteractingObjectChange:Add(LootingEvtLogic._OnGameWaitingListInteractingObjectChange)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnInteractDetailNotify:Add(LootingEvtLogic._OnInteractDetailNotify)
  UDFMGameplayGlobalDelegates.Get(gameInst).CloseInteractDetailNotify:Add(LootingEvtLogic._OnCloseItemDetailForLootPanel)
  if DFHD_LUA == 1 then
    UDFMGameplayGlobalDelegates.Get(gameInst).OnSwitchInteractDetailNotify:Add(LootingEvtLogic._OnSwitchInteractDetailNotify)
  end
  UDFMGameplayGlobalDelegates.Get(gameInst).OnUnEquipAmmoResult:Add(LootingEvtLogic._OnBulletUnEquip)
  UGPGameplayDelegates.Get(gameInst).OnPlayerItemMarkingInfoArrayChange:Add(LootingEvtLogic._OnPlayerItemMarkingInfoArrayChange)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGameInventoryPickupChanged:Add(LootingEvtLogic._OnGameInventoryPickupChanged)
  UGPGameplayGlobalDelegates.Get(gameInst).OnOBFreeCameraStateModify:Add(LootingEvtLogic._OnOBFreeCameraStateModify)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(LootingEvtLogic._OnRelayConnected)
  UDFMGameplayDelegates.Get(gameInst).OnClientACertainPlayerMatchOver:Add(LootingEvtLogic._OnClientACertainPlayerMatchOver)
  UGPGameplayGlobalDelegates.Get(gameInst).OnNetReconnectSuccess:Add(LootingEvtLogic._OnNetReconnectSuccess)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnShowHongBaoTipDelegate:Add(LootingEvtLogic._OnShowHongBaoTip)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnRepInventoryRepData:Add(LootingEvtLogic.OnRepInventoryRepData)
  UDFMGameHudDelegates.Get(gameInst).OnDeathDetailUIVisibilityChanged:Add(LootingEvtLogic.OnDeathDetailUIVisibilityChanged)
  Module.SystemSetting.Config.Event.evtSpectateLootingStateChanged:AddListener(LootingEvtLogic._OnSpectateLootingStateChanged)
  Module.SystemSetting.Config.Event.evtSystemSettingMainUIOpen:AddListener(LootingEvtLogic._OnSystemSettingMainUIOpen)
  Module.SystemSetting.Config.Event.evtSystemSettingMainUIClose:AddListener(LootingEvtLogic._OnSystemSettingMainUIClose)
  Module.SystemSetting.Config.Event.evtSettingMainShowBeginHD:AddListener(LootingEvtLogic._OnSystemSettingMainUIOpen)
  Module.SystemSetting.Config.Event.evtSettingMainHideHD:AddListener(LootingEvtLogic._OnSystemSettingMainUIClose)
end

-- Original source @LootingEvtLogic.lua, lines 184-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:UnBindLuaEvents]
LootingEvtLogic.UnBindLuaEvents = function()
  if not LootingEvtLogic.bHasBindEvents then
    return
  end
  logerror("LootingEvtLogic.UnBindLuaEvents")
  LootingEvtLogic.bHasBindEvents = false
  LootingSearchLogic.UnBindLuaEvents()
  CommonWidgetConfig.Events.evtItemClicked:RemoveListener(LootingEvtLogic._OnItemClicked)
  CommonWidgetConfig.Events.evtItemDoubleClicked:RemoveListener(LootingEvtLogic._OnItemDoubleClicked)
  CommonWidgetConfig.Events.evtItemClickedRight:RemoveListener(LootingEvtLogic._OnItemClickedRight)
  Module.Looting.Config.Events.evtOnSlotClicked:RemoveListener(LootingEvtLogic._OnSlotClicked)
  Module.Looting.Config.Events.evtOnSlotDoubleClicked:RemoveListener(LootingEvtLogic._OnItemDoubleClicked)
  Module.ItemDetail.Config.evtItemDetailPanelClosed:RemoveListener(LootingEvtLogic._OnItemDetailPanelClosed)
  LuaGlobalEvents.evtInGameControllerInited:RemoveListener(LootingEvtLogic._OnGPLogicInit)
  Server.LootingServer.Events.evtSmallBag2BigBag:RemoveListener(LootingEvtLogic._OnSwitchBagWarning)
  Server.LootingServer.Events.evtPlayerItemsFetched:RemoveListener(LootingEvtLogic._OnPlayerItemsFetched)
  Server.LootingServer.Events.evtLootingItemMove:RemoveListener(LootingEvtLogic._OnLootingItemMove)
  local gameInst = GetGameInstance()
  UDFMGameHudDelegates.Get(gameInst).OnHandleSettlementHUD:Remove(LootingEvtLogic._OnCloseItemHUD)
  UGPGameplayGlobalDelegates.Get(gameInst).OnHUDHealthDamaged:Remove(LootingEvtLogic._OnHUDHealthDamaged)
  if Facade.GameFlowManager:IsUseNewHUDFramework() then
    if LootingEvtLogic._onHudStateChangedDelegate then
      local newHudManager = Facade.GameFlowManager:GetNewHUDManager(true)
      if isvalid(newHudManager) then
        logerror("LootingEvtLogic.UnBindLuaEvents UnBind OnHUDStateChanged", newHudManager)
        newHudManager.OnHUDStateChanged:Remove(LootingEvtLogic._onHudStateChangedDelegate)
      else
        logerror("LootingEvtLogic.UnBindLuaEvents unable to get NewHudManager")
      end
      LootingEvtLogic._onHudStateChangedDelegate = nil
    end
  else
    local hudLayerController = Facade.UIManager:GetHUDLayerController()
    hudLayerController.evtOnHUDStateChanged:RemoveListener(LootingEvtLogic._OnHudStateChanged)
  end
  ULuaSubsystem.Get().OnLuaClientSeamlessTravelEnd:Remove(LootingEvtLogic._InitWishItemInfos)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnFastEquipResult:Remove(LootingEvtLogic._OnFastEquipResult)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnFastEquipSuccess:Remove(LootingEvtLogic._OnFastEquipSuccess)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnItemMoveResult:Remove(LootingEvtLogic._OnItemMoveResult)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGameWaitingListInteractingObjectChange:Remove(LootingEvtLogic._OnGameWaitingListInteractingObjectChange)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnInteractDetailNotify:Remove(LootingEvtLogic._OnInteractDetailNotify)
  UDFMGameplayGlobalDelegates.Get(gameInst).CloseInteractDetailNotify:Remove(LootingEvtLogic._OnCloseItemDetailForLootPanel)
  if DFHD_LUA == 1 then
    UDFMGameplayGlobalDelegates.Get(gameInst).OnSwitchInteractDetailNotify:Remove(LootingEvtLogic._OnSwitchInteractDetailNotify)
    local inputMonitor = Facade.UIManager:GetInputMonitor()
  end
  UDFMGameplayGlobalDelegates.Get(gameInst).OnUnEquipAmmoResult:Remove(LootingEvtLogic._OnBulletUnEquip)
  UGPGameplayDelegates.Get(gameInst).OnPlayerItemMarkingInfoArrayChange:Remove(LootingEvtLogic._OnPlayerItemMarkingInfoArrayChange)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGameInventoryPickupChanged:Remove(LootingEvtLogic._OnGameInventoryPickupChanged)
  UGPGameplayGlobalDelegates.Get(gameInst).OnOBFreeCameraStateModify:Remove(LootingEvtLogic._OnOBFreeCameraStateModify)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(LootingEvtLogic._OnRelayConnected)
  UDFMGameplayDelegates.Get(gameInst).OnClientACertainPlayerMatchOver:Remove(LootingEvtLogic._OnClientACertainPlayerMatchOver)
  UGPGameplayGlobalDelegates.Get(gameInst).OnNetReconnectSuccess:Remove(LootingEvtLogic._OnNetReconnectSuccess)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnShowHongBaoTipDelegate:Remove(LootingEvtLogic._OnShowHongBaoTip)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnRepInventoryRepData:Remove(LootingEvtLogic.OnRepInventoryRepData)
  UDFMGameHudDelegates.Get(gameInst).OnDeathDetailUIVisibilityChanged:Remove(LootingEvtLogic.OnDeathDetailUIVisibilityChanged)
  Module.SystemSetting.Config.Event.evtSpectateLootingStateChanged:RemoveListener(LootingEvtLogic._OnSpectateLootingStateChanged)
  Module.SystemSetting.Config.Event.evtSystemSettingMainUIOpen:RemoveListener(LootingEvtLogic._OnSystemSettingMainUIOpen)
  Module.SystemSetting.Config.Event.evtSystemSettingMainUIClose:RemoveListener(LootingEvtLogic._OnSystemSettingMainUIClose)
  Module.SystemSetting.Config.Event.evtSettingMainShowBeginHD:RemoveListener(LootingEvtLogic._OnSystemSettingMainUIOpen)
  Module.SystemSetting.Config.Event.evtSettingMainHideHD:RemoveListener(LootingEvtLogic._OnSystemSettingMainUIClose)
end

-- Original source @LootingEvtLogic.lua, lines 273-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:ResetField]
LootingEvtLogic.ResetField = function()
  getField():SetMainPanel(nil)
  getField():SetMainPanelHandle(nil)
  getField():SetPickupPanelWaitTimer(nil)
  getField():SetCurSelectedItem(nil)
  getField():SetlootSearchHudHandle(nil)
  getField():SetItemDetailPanelHandle(nil)
  getField():SetCurSearchingBox(nil)
  getField():SetCurSearchInfo(nil)
  Server.LootingServer:SetCurrentSelectorData(nil)
  getField():SetItemDetailForLootHandle(nil)
  getField():SetItemDetailForLootPanel(nil)
  getField():SetLootedInteractors({})
  getField().bOBIsActivelyOpenBag = false
  getField().pickupItem = nil
  getField().gid2LastPickupTime = {}
  getField().openBagTime = 0
  getField().reqUnEquipAmmoTime = 0
  getField().bHasEverSwim = false
  getField().safeBoxSkinID = 0
  getField().bIsCreatingUIForCollectionRoom = false
  getField().bHasFullUpdateOBData = false
  getField().bNeedRecoverSpectateUI = false
  getField().bHasMoveToNewPlayer = false
  getField().allowPickupTime = nil
  getField().bIsPreCreatingUI = false
end

-- Original source @LootingEvtLogic.lua, lines 304-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnHUDHealthDamaged]
LootingEvtLogic.OnHUDHealthDamaged = function(self)
  if Facade.GameFlowManager:IsInOBMode() then
    return
  end
  loginfo("LootingEvtLogic:_OnHUDHealthDamaged")
  local clientSolSetting = ClientSolSetting.Get(GetWorld())
  if not clientSolSetting.bHurtCloseLootPanel then
    logwarning("LootingEvtLogic._OnHUDHealthDamaged unable to close looting panel because clientSolSetting.bHurtCloseLootPanel == false")
    return
  end
  LootingEvtLogic._OnCloseItemHUD()
end

-- Original source @LootingEvtLogic.lua, lines 318-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnCloseItemHUD]
LootingEvtLogic.OnCloseItemHUD = function()
  Module.Looting:StopAllLoots()
end

-- Original source @LootingEvtLogic.lua, lines 322-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnHudStateChanged]
LootingEvtLogic.OnHudStateChanged = function(state)
  loginfo("LootingEvtLogic._OnHudStateChanged")
  if not getField().bHasEverSwim and Facade.GameFlowManager:HasHUDState("GHS_SwimUnderWater") then
    getField().bHasEverSwim = true
  end
  for _, stopLootState in ipairs(LootingConfig.HUD_NAMES_TO_STOP_LOOT) do
    if Facade.GameFlowManager:HasHUDState(stopLootState) then
      LootingEvtLogic._OnCloseItemHUD()
      return
    end
  end
  if not getField():IsLootPanelOrBag() then
    local obInvMgr = Facade.GameFlowManager:GetOBInvMgr()
    if isvalid(obInvMgr) and obInvMgr.bIsOpenBag then
      if Facade.GameFlowManager:IsInSpectateMode() then
        logerror("LootingEvtLogic._OnHudStateChanged ob openbag")
        LootingEvtLogic.CheckAndUpdateOBLootState()
        return
      elseif obInvMgr.LootingObj ~= nil then
        local bIsOBFreeCamera = UGPBattleFieldSystem.Get(GetWorld()).bIsOBFreeCamera
        if not bIsOBFreeCamera then
          logerror("LootingEvtLogic._OnHudStateChanged ob openbag")
          LootingEvtLogic.CheckAndUpdateOBLootState()
        end
        return
      end
    end
  end
end

-- Original source @LootingEvtLogic.lua, lines 357-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnFastEquipResult]
LootingEvtLogic.OnFastEquipResult = function(fastEquipResult)
  if fastEquipResult == EFastEquipResult.EFastEquipResult_NotEngouhSpace then
    Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.FastEquipResult_NoEnoughSpace)
  elseif fastEquipResult == EFastEquipResult.EFastEquipResult_UnknownError then
  elseif fastEquipResult == EFastEquipResult.EFastEquipResult_CantFastEquip then
    Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.FastEquipResult_CantFastEquip)
  else
    if fastEquipResult == EFastEquipResult.EFastEquipResult_NotAllowedWhenReloading then
      Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.FastEquipResult_NotAllowedWhenReloading)
    else
    end
  end
end

-- Original source @LootingEvtLogic.lua, lines 371-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnFastEquipSuccess]
LootingEvtLogic.OnFastEquipSuccess = function(fastEquipResult, fastEquipInfo, opItemId, bHasSwapItems)
  if fastEquipInfo.bSuccess then
    if fastEquipResult == EFastEquipResult.EFastEquipResult_UnEquipSuccess then
      return
    end
    local nameList = {}
    if not bHasSwapItems then
      for _, itemId in ipairs(fastEquipInfo.RecyclePartItemIds) do
        if itemId ~= opItemId then
          local bIsVirtualPart = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemId)
          if not bIsVirtualPart then
            local itemCfg = ItemConfigTool.GetItemConfigById(itemId)
            table.insert(nameList, itemCfg.Name)
          end
        end
      end
      if 0 < #nameList then
        local opItem = ItemConfigTool.GetItemConfigById(opItemId)
        local opItemName = opItem.name
        local names = table.concat(nameList, tostring(LootingConfig.Loc.PartItemRemoveSplit))
        Module.CommonTips:ShowSimpleTip(string.format(LootingConfig.Loc.PartItemExchange, names, opItemName))
      end
    end
  end
end

-- Original source @LootingEvtLogic.lua, lines 398-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnItemMoveResult]
LootingEvtLogic.OnItemMoveResult = function(cmdGid, moveResult, moveExtraInfo)
  local refCmd = Server.LootingServer:RemoveMoveCmdCache(cmdGid)
  if not refCmd then
    return
  end
  if refCmd.bIsForUnknownPickup then
    if moveResult == EItemMoveResult.EItemMoveResult_Success then
      local itemConfig = ItemConfigTool.GetItemConfigById(moveExtraInfo.PickupItemID)
      if itemConfig and itemConfig.Name then
        Module.CommonTips:ShowSimpleTip(string.format(LootingConfig.Loc.SucceedToPickup, itemConfig.Name))
      else
        logerror("LootingEvtLogic._OnItemMoveResult fail to find item name for unknown pickup ItemID", moveExtraInfo.PickupItemID)
      end
    elseif LootingConfig.MapItemMoveResult2Tip[moveResult] then
      Module.CommonTips:ShowSimpleTip(LootingConfig.MapItemMoveResult2Tip[moveResult])
    elseif moveResult == EItemMoveResult.EItemMoveResult_SpaceNotFound then
      Module.CommonTips:ShowSimpleTip(LootingConfig.MapItemMoveResult2Tip[EItemMoveResult.EItemMoveResult_NoEnoughSpace])
    end
    return
  end
  if refCmd.item and refCmd.item.gid then
    Server.LootingServer.gid2LastMoveTime[refCmd.item.gid] = nil
    getField().gid2LastPickupTime[refCmd.item.gid] = nil
  end
  if moveResult ~= EItemMoveResult.EItemMoveResult_Success and refCmd.bPrebehave then
    refCmd:RevertLocalProcess(true, true)
  end
  local item = refCmd.item
  local bHasShowTips = false
  if item and item.id and moveResult == EItemMoveResult.EItemMoveResult_ItemBelongsToOtherPlayer then
    local itemConfig = ItemConfigTool.GetItemConfigById(item.id)
    if itemConfig then
      Module.CommonTips:ShowSimpleTip(string.format(LootingConfig.Loc.LootingFail_ItemBelongsToOtherPlayer_ShowItemName, itemConfig.Name))
      bHasShowTips = true
    end
  end
  if not bHasShowTips then
    local tip = LootingLogic.GetLootResultTip(moveResult, refCmd)
    if tip then
      Module.CommonTips:ShowSimpleTip(tip)
    end
  end
  local srcSlot = refCmd:GetSourceSlot()
  local tarSlot = refCmd:GetTargetSlot()
  if moveResult == EItemMoveResult.EItemMoveResult_Success then
    if #moveExtraInfo.HighlightMomentItemInfos > 0 then
      local pc = Facade.GameFlowManager:GetPlayerController()
      if iscppvalid(pc) then
        local highlightMomentComponent = pc:GetComponentByClass(UHighlightMomentComponent)
        if iscppvalid(highlightMomentComponent) then
          local invMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
          if iscppvalid(invMgr) then
            for _, HighlightMomentItemInfo in ipairs(moveExtraInfo.HighlightMomentItemInfos) do
              local pickupItem = Server.LootingServer:GetItemDataByGid(HighlightMomentItemInfo.ItemGid)
              local rawCppInfo = pickupItem and pickupItem:GetRawCppInfo()
              if iscppvalid(rawCppInfo) then
                highlightMomentComponent:OnReceiveItemHighlightMomentItemInfo(invMgr, rawCppInfo, HighlightMomentItemInfo)
              end
            end
          end
        end
      end
    end
    if ItemOperaTool.bIsInCollectionRoom then
      if srcSlot and srcSlot:GetSlotGroup() == ESlotGroup.Nearby and tarSlot and tarSlot:GetSlotGroup() == ESlotGroup.CollectionRoom then
        Module.CollectionRoom:AddPickupTimes(1)
      end
      if srcSlot and srcSlot:GetSlotGroup() == ESlotGroup.CollectionRoom and tarSlot and tarSlot:GetSlotGroup() == ESlotGroup.Nearby and 0 < #refCmd.TargetLootObjs then
        Module.CollectionRoom:AddPickupTimes(1)
      end
    end
    local curSelectedView = getField():GetCurSelectedItem()
    if curSelectedView then
      LootingInputLogic.SetIVSelected(curSelectedView, false)
    end
    if item and srcSlot and (srcSlot:GetSlotGroup() == ESlotGroup.Nearby or srcSlot:GetSlotGroup() == ESlotGroup.DeadBody) and tarSlot and tarSlot:GetSlotGroup() == ESlotGroup.Player then
      local finalTip
      if Server.InventoryServer:CheckItemMarked(item.id) and not item:CheckIsTeammateBind() then
        local markPropInfo = Server.InventoryServer:GetItemMarkProp(item.id)
        if markPropInfo.mark_num == -1 then
          finalTip = string.format(LootingConfig.Loc.ItemPickupTip_MarkItem_Infinity, item.name)
        else
          local alreadyHasNum = 0
          local hasReplicateThisItem = false
          for _, alreadyHasItem in Server.InventoryServer:GetItemsIterator(ESlotGroup.Player) do
            if alreadyHasItem.id == item.id and not alreadyHasItem:CheckIsTeammateBind() then
              alreadyHasNum = alreadyHasNum + alreadyHasItem.num
              if alreadyHasItem.gid == item.gid then
                hasReplicateThisItem = true
              end
            end
          end
          local num
          if hasReplicateThisItem then
            num = markPropInfo.mark_num - alreadyHasNum
          else
            num = markPropInfo.mark_num - alreadyHasNum - 1
          end
          if 0 < num then
            finalTip = string.format(LootingConfig.Loc.ItemPickupTip_MarkItem_NotEnough, item.name, num)
          else
            finalTip = string.format(LootingConfig.Loc.ItemPickupTip_MarkItem_Enough, item.name)
          end
        end
      elseif ItemBaseTool.IsContractItem(item) then
        finalTip = string.format(LootingConfig.Loc.ItemPickupTip_ContractItem, item.name)
      elseif getField():GetCurrentLootUIState() == LootingConfig.ELootUIState.None then
        local formatTxt
        local name = item.name
        local targetPosName = tarSlot:GetSlotName()
        if item:IsBullet() then
          local num = moveExtraInfo.PickupAmmoNum
          local lvl = item.quality
          if IsHD() then
            formatTxt = LootingConfig.Loc.ItemPickupTip_Bullet_PC
          else
            formatTxt = LootingConfig.Loc.ItemPickupTip_Bullet
          end
          local params = {
            ItemNum = num,
            ItemLevel = lvl,
            ItemName = name,
            SlotName = targetPosName
          }
          finalTip = StringUtil.Key2StrFormat(formatTxt, params)
        else
          if IsHD() then
            if tarSlot:IsContainerSlot() then
              formatTxt = LootingConfig.Loc.ItemPickupTip_Common_PC
            else
              formatTxt = LootingConfig.Loc.ItemPickupTip_Equip_PC
            end
          elseif tarSlot:IsContainerSlot() then
            formatTxt = LootingConfig.Loc.ItemPickupTip_Common
          else
            formatTxt = LootingConfig.Loc.ItemPickupTip_Equip
          end
          finalTip = string.format(formatTxt, name, targetPosName)
        end
      end
      local defaultFeature = item:GetFeature(EFeatureType.Default)
      if defaultFeature and defaultFeature:IsGoldNest() and item:GetOwnerPlayerId() ~= Facade.GameFlowManager:GetPlayerUin() then
        finalTip = nil
      end
      if finalTip then
        Module.CommonTips:ShowSimpleTip(finalTip)
      end
    end
    if #refCmd.targetItems == 1 then
      local targetItem = refCmd.targetItems[1]
      local oldEquipmentFeature = item:GetFeature(EFeatureType.Equipment)
      local newEquipmentFeature = targetItem:GetFeature(EFeatureType.Equipment)
      local bShowTip = false
      if srcSlot:IsEquipableSlot() and srcSlot:GetSlotGroup() == ESlotGroup.Player then
        bShowTip = true
      else
        if tarSlot:IsEquipableSlot() and tarSlot:GetSlotGroup() == ESlotGroup.Player then
          bShowTip = true
          oldEquipmentFeature, newEquipmentFeature = newEquipmentFeature, oldEquipmentFeature
        else
        end
      end
      if moveExtraInfo.ItemMoveExtraType == EItemMoveExtraType.TriggerContainerReplaceFailBackup then
        bShowTip = false
      end
      if bShowTip and oldEquipmentFeature and newEquipmentFeature then
        local tip
        if oldEquipmentFeature:IsHelmet() and newEquipmentFeature:IsHelmet() then
          local HelmetFunctionRow = UHelmetFunctionMgr.Get():GetRow(newEquipmentFeature._id)
          HeadsetId = HelmetFunctionRow.HeadsetId
          local HeadsetAudioRow = UHeadsetAudioPostProcessTableManager.Get():GetRow(HeadsetId)
          if isvalid(HeadsetAudioRow) and 0 < HeadsetAudioRow.HeadsetId and HeadsetAudioRow.AudioRangeScaler ~= 100 then
            if HeadsetAudioRow.AudioRangeScaler > 100 then
              local AudioRangeRate = HeadsetAudioRow.AudioRangeScaler - 100
              tip = string.format(LootingConfig.Loc.EquipmentReplaceTip_Helmet, newEquipmentFeature.ArmorLevel, newEquipmentFeature.curDurability, AudioRangeRate)
            else
              local AudioRangeRate = 100 - HeadsetAudioRow.AudioRangeScaler
              tip = string.format(LootingConfig.Loc.EquipmentReplaceTip_Helmet_DebuffSound, newEquipmentFeature.ArmorLevel, newEquipmentFeature.curDurability, AudioRangeRate)
            end
          else
            tip = string.format(LootingConfig.Loc.EquipmentReplaceTip_Helmet_NoSoundBuff, newEquipmentFeature.ArmorLevel, newEquipmentFeature.curDurability)
          end
        elseif oldEquipmentFeature:IsBreastPlate() and newEquipmentFeature:IsBreastPlate() then
          tip = string.format(LootingConfig.Loc.EquipmentReplaceTip_BreastPlate, newEquipmentFeature.ArmorLevel, newEquipmentFeature.curDurability)
        elseif oldEquipmentFeature:IsBag() and newEquipmentFeature:IsBag() or oldEquipmentFeature:IsChestHanging() and newEquipmentFeature:IsChestHanging() then
          local bIsBag = oldEquipmentFeature:IsBag()
          local aSpaceSize = oldEquipmentFeature:GetContainerSize()
          local bSpaceSize = newEquipmentFeature:GetContainerSize()
          local subTxt
          if aSpaceSize < bSpaceSize then
            subTxt = string.format("<customstyle color=\"Color_DarkPositive\">+%d</>", bSpaceSize - aSpaceSize)
          elseif aSpaceSize > bSpaceSize then
            subTxt = string.format("<customstyle color=\"Color_DarkNegative\">%d</>", bSpaceSize - aSpaceSize)
          end
          if subTxt then
            if bIsBag then
              tip = string.format(LootingConfig.Loc.EquipmentReplaceTip_Bag, subTxt)
            else
              tip = string.format(LootingConfig.Loc.EquipmentReplaceTip_ChestHanging, subTxt)
            end
          end
        end
        if tip then
          Module.CommonTips:ShowSimpleTip(tip)
        end
      end
    end
  else
    Module.CommonWidget:NotifyItemMoveFail(item)
  end
  local serverMoveResult
  if moveResult == EItemMoveResult.EItemMoveResult_Success then
    serverMoveResult = ItemMoveCmd.EClientMoveResult.Success
  elseif moveResult == EItemMoveResult.EItemMoveResult_NoEnoughSpace or moveResult == EItemMoveResult.EItemMoveResult_MoveBagNoEnoughSpace then
    serverMoveResult = ItemMoveCmd.EClientMoveResult.NotEnoughSpace
  else
    serverMoveResult = ItemMoveCmd.EClientMoveResult.Other
  end
  refCmd:SendLootBebavior(serverMoveResult)
end

-- Original source @LootingEvtLogic.lua, lines 690-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnNotifyLootSearchInfo]
LootingEvtLogic.OnNotifyLootSearchInfo__L690_692 = function(lootSearchInfo)
  log("_OnNotifyLootSearchInfo", lootSearchInfo.RefInteractor)
end

-- Original source @LootingEvtLogic.lua, lines 694-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnNotifyLootSearchDone]
LootingEvtLogic.OnNotifyLootSearchDone = function(searchBox)
  log("_OnNotifyLootSearchDone", searchBox)
end

-- Original source @LootingEvtLogic.lua, lines 698-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnNotifyLootSearchCancel]
LootingEvtLogic.OnNotifyLootSearchCancel = function(searchBox)
  log("_OnNotifyLootSearchCancel", searchBox)
end

-- Original source @LootingEvtLogic.lua, lines 702-704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnInteractDetailNotify]
LootingEvtLogic.OnInteractDetailNotify = function(itemId, pickup, btnType)
  LootingLogic.OnInteractDetailNotify(itemId, pickup, btnType)
end

-- Original source @LootingEvtLogic.lua, lines 706-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnSwitchInteractDetailNotify]
LootingEvtLogic.OnSwitchInteractDetailNotify = function(itemId, pickup, btnType)
  LootingLogic.OnSwitchInteractDetailNotify(itemId, pickup, btnType)
end

-- Original source @LootingEvtLogic.lua, lines 710-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnCloseItemDetailForLootPanel]
LootingEvtLogic.OnCloseItemDetailForLootPanel = function()
  LootingLogic.TryCloseInteractDetailNotify()
end

-- Original source @LootingEvtLogic.lua, lines 714-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnGameWaitingListInteractingObjectChange]
LootingEvtLogic.OnGameWaitingListInteractingObjectChange = function(self)
  local curSearchingBox = getField():GetCurSearchingBox()
  local bStillInInteractor = false
  if curSearchingBox then
    local interatorComponent = LootingLogic.GetInteratorComponent()
    if interatorComponent then
      for _, interactor in pairs(interatorComponent.AllWaitingListInteractingObject) do
        if interactor == curSearchingBox then
          bStillInInteractor = true
          break
        end
      end
    end
  end
end

-- Original source @LootingEvtLogic.lua, lines 734-744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_PostOnGameHudStateChanged]
LootingEvtLogic.PostOnGameHudStateChanged = function(self)
  local function fDelayCheckInSettlement()
    local hudLayerController = Facade.UIManager:GetHUDLayerController()
    
    local hudState = hudLayerController and hudLayerController.state or nil
    if hudState and hudState:HasState(GameHUDState.GHS_Settlement) then
      Module.Looting:StopAllLoots()
    end
  end

  Timer.DelayCall(LuaGlobalConst.TIMER_DURACTION_FOR_ONE_FLAME, fDelayCheckInSettlement)
end

-- Original source @LootingEvtLogic.lua, lines 746-751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnGPLogicInit]
LootingEvtLogic.OnGPLogicInit = function()
  Server.LootingServer:FetchPlayerItems()
  LootingEvtLogic._InitWishItemInfos()
end

-- Original source @LootingEvtLogic.lua, lines 753-774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnSwitchBagWarning]
LootingEvtLogic.OnSwitchBagWarning = function(moveCmd)
  local srcItem = moveCmd.item

  local function fSwitchBagConfirm()
    if moveCmd:CheckIsValid() then
      Server.LootingServer:ProcessItemMoveCmd(moveCmd)
    end
  end

  local msg = ""
  if srcItem.itemSubType == EEquipmentType.ChestHanging then
    msg = LootingConfig.Loc.SwitchBagWarning_Text_ChestHanging
  elseif srcItem.itemSubType == EEquipmentType.Bag then
    msg = LootingConfig.Loc.SwitchBagWarning_Text_Bag
  end
  Module.CommonTips:ShowConfirmWindow(msg, fSwitchBagConfirm)
end

-- Original source @LootingEvtLogic.lua, lines 776-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnItemClicked]
LootingEvtLogic.OnItemClicked = function(itemView)
  LootingInputLogic.OnIVClicked(itemView)
end

-- Original source @LootingEvtLogic.lua, lines 780-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnSlotClicked]
LootingEvtLogic.OnSlotClicked = function(slotView)
  LootingInputLogic.SetIVSelected(slotView, nil, false)
end

-- Original source @LootingEvtLogic.lua, lines 785-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnItemDoubleClicked]
LootingEvtLogic.OnItemDoubleClicked = function(itemView)
  LootingOperaLogic.AutoProcessItem(itemView.item)
end

-- Original source @LootingEvtLogic.lua, lines 790-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnItemClickedRight]
LootingEvtLogic.OnItemClickedRight = function(itemView, globalPosition)
  local item = itemView.item
  LootingInputLogic.SetIVSelected(itemView, nil, false, true, globalPosition)
end

-- Original source @LootingEvtLogic.lua, lines 796-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnItemDetailPanelClosed]
LootingEvtLogic.OnItemDetailPanelClosed = function(item)
  local curSelectedItem = Module.CommonWidget:GetInGameSelectedItem()
  if item == curSelectedItem then
    Module.CommonWidget:SetInGameSelectedItem(nil)
  end
end

-- Original source @LootingEvtLogic.lua, lines 803-809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnPlayerItemsFetched]
LootingEvtLogic.OnPlayerItemsFetched = function(bShouldCloseBagPanel)
  if bShouldCloseBagPanel then
    Module.Looting:StopAllLoots()
  end
end

-- Original source @LootingEvtLogic.lua, lines 811-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnLootingItemMove]
LootingEvtLogic.OnLootingItemMove = function(moveItemInfo)
  LootingEvtLogic._CheckFirstPickUpTeamMateItem(moveItemInfo)
  LootingEvtLogic._CheckSwitchFromLoot2BagView(moveItemInfo)
end

-- Original source @LootingEvtLogic.lua, lines 827-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_CheckFirstPickUpTeamMateItem]
LootingEvtLogic.CheckFirstPickUpTeamMateItem = function(moveItemInfo)
  LootingLogic.CheckFirstPickUpTeamMateItem(moveItemInfo)
end

-- Original source @LootingEvtLogic.lua, lines 832-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_CheckSwitchFromLoot2BagView]
LootingEvtLogic.CheckSwitchFromLoot2BagView = function(moveItemInfo)
  local currentType = Server.LootingServer:GetCurrentInteractorType()
  local bShouldSwitch = false
  if currentType == EGamePickupType.NearbyPickups then
    local slot = Server.InventoryServer:GetSlot(ESlotType.NearbyPickups, ESlotGroup.Nearby)
    bShouldSwitch = slot:GetItemsNum() == 0
  end
  if bShouldSwitch then
    log("Trigger SwitchFromLoot2BagView")
    Module.Looting:SwitchFromLoot2BagView()
  end
end

-- Original source @LootingEvtLogic.lua, lines 872-910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_InitWishItemInfos]
LootingEvtLogic.InitWishItemInfos__L872_910 = function()
  if GetInGameController() and (GetInGameController():GetGamePlayerMode() == EDFMGamePlayMode.GamePlayMode_SOL or GetInGameController():GetGamePlayerMode() == EDFMGamePlayMode.GamePlayMode_Raid) then
    local playerState = Facade.GameFlowManager:GetPlayerState()
    if playerState then
      local mapInfoComp = playerState.MapInfoComp
      if mapInfoComp then
        local wishList = Module.Inventory:GetWishList(2)
        local bigMapWishItemInfos = {}
        log("azhengzheng:Reset wish list!")
        mapInfoComp.WishItemInfos = {}
        if wishList then
          for _, markProp in ipairs(wishList) do
            local itemCfg = ItemConfigTool.GetItemConfigById(markProp.prop.id)
            if itemCfg then
              local bigMapWishItemInfo = FBigMapWishItemInfo()
              bigMapWishItemInfo.ItemId = markProp.prop.id
              bigMapWishItemInfo.ItemName = itemCfg.Name
              bigMapWishItemInfo.CurCount = 0
              bigMapWishItemInfo.TargetCount = markProp.mark_num
              local sourceMap = {}
              if itemCfg and 0 < #itemCfg.SourceMapId then
                for idx, mapId in pairs(itemCfg.SourceMapId) do
                  if mapId ~= 0 then
                    table.insert(sourceMap, itemCfg.SourceMapDesc[idx])
                  end
                end
                bigMapWishItemInfo.SourceArr = sourceMap
              end
              table.insert(bigMapWishItemInfos, bigMapWishItemInfo)
            end
          end
        end
        log("azhengzheng:Get wish list success!count list number is" .. #bigMapWishItemInfos .. ".")
        mapInfoComp.WishItemInfos = bigMapWishItemInfos
      end
    end
  end
end

-- Original source @LootingEvtLogic.lua, lines 913-974.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnBulletUnEquip]
LootingEvtLogic.OnBulletUnEquip = function(NotifyStructs, resultCode)
  if 0 < resultCode then
    local num = 0
    for key, value in pairs(NotifyStructs) do
      num = num + value.Num
    end
    if resultCode == EUnequipAmmoResultNotifyCode.BulletUnequipToGround then
      Module.CommonTips:ShowSimpleTip(string.format(LootingConfig.Loc.BulletUnequipToGround, num))
    else
      Module.CommonTips:ShowSimpleTip(string.format(LootingConfig.Loc.BulletUnequipCommon, num))
    end
  else
    Module.CommonTips:ShowSimpleTip(string.format(LootingConfig.Loc.BulletUnequipFailed))
  end
end

-- Original source @LootingEvtLogic.lua, lines 976-978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnPlayerItemMarkingInfoArrayChange]
LootingEvtLogic.OnPlayerItemMarkingInfoArrayChange = function()
  LootingMarkItemLogic.BroadcastPlayerItemMarkingInfoArrayChange()
end

-- Original source @LootingEvtLogic.lua, lines 980-995.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnGameInventoryPickupChanged]
LootingEvtLogic.OnGameInventoryPickupChanged = function(pickup)
  if pickup then
    local itemDetailForLoot = getField():GetItemDetailForLootPanel()
    if itemDetailForLoot and itemDetailForLoot.IsVisible and itemDetailForLoot:IsVisible() then
      local item = itemDetailForLoot:GetCurrentItem()
      if item then
        local itemInfo = pickup:GetPickupItemInfo()
        if item.gid == itemInfo:GetGID() then
          item:SetRawCppInfo(itemInfo)
          Server.LootingServer.Events.evtLootingItemMove:Invoke({
            Reason = PropChangeType.Modify,
            item = item
          })
        end
      end
    end
  end
end

-- Original source @LootingEvtLogic.lua, lines 997-1009.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnOBFreeCameraStateModify]
LootingEvtLogic.OnOBFreeCameraStateModify = function(self, bIsOBFreeCamera)
  local obInvMgr = Facade.GameFlowManager:GetOBInvMgr()
  if not isvalid(obInvMgr) then
    return
  end
  if bIsOBFreeCamera then
    Module.Looting:StopAllLoots()
  elseif obInvMgr.LootingObj ~= nil and not getField():IsLootPanelOrBag() then
    LootingEvtLogic.CheckAndUpdateOBLootState()
  end
end

-- Original source @LootingEvtLogic.lua, lines 1011-1018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnRelayConnected]
LootingEvtLogic.OnRelayConnected = function(self)
  if Server.MatchServer.lastReconnectPanelConfirmTime > 0 and TimeUtil.GetCurrentTimeMillis() - Server.MatchServer.lastReconnectPanelConfirmTime < 5 then
    log("_OnRelayConnected")
    Module.Looting:StopAllLoots()
  end
end

-- Original source @LootingEvtLogic.lua, lines 1020-1025.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnClientACertainPlayerMatchOver]
LootingEvtLogic.OnClientACertainPlayerMatchOver = function(playerUin)
  if Facade.GameFlowManager:GetOBPlayerUin() == playerUin then
    log("_OnClientACertainPlayerMatchOver", playerUin)
    Module.Looting:StopAllLoots()
  end
end

-- Original source @LootingEvtLogic.lua, lines 1027-1044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnNetReconnectSuccess]
LootingEvtLogic.OnNetReconnectSuccess = function()
  if Facade.GameFlowManager:IsInOBMode() then
    return
  end
  logerror("LootingEvtLogic._OnNetReconnectSuccess")
  Timer.DelayCall(LootingConfig.DELAY_CLOSE_TIME, function()
    local bBagOpened = Module.Looting:IsLootPanelOrBag()
    Server.LootingServer:FetchPlayerItems()
    if not bBagOpened then
      local character = Facade.GameFlowManager:GetCharacter()
      if character and character.LootingState ~= EPlayerLootingState.EPlayerLootingState_None then
        Server.LootingServer:SetPlayerLootingState(EPlayerLootingState.EPlayerLootingState_None)
      end
    end
  end)
end

-- Original source @LootingEvtLogic.lua, lines 1046-1057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnShowHongBaoTip]
LootingEvtLogic.OnShowHongBaoTip = function(index, itemID, pos)
  logerror("LootingEvtLogic._OnShowHongBaoTip", index, itemID, pos)
  if LootingConfig.Loc.SendAndReceiveHongBao[index] then
    if index == 6 or index == 10 then
      local itemConfig = ItemConfigTool.GetItemConfigById(itemID)
      local slotConfig = SlotConfig.GetSlotConfigByType(pos)
      Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(LootingConfig.Loc.SendAndReceiveHongBao[index], {
        Item = itemConfig.Name,
        Pos = slotConfig.name
      }))
    else
      Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.SendAndReceiveHongBao[index])
    end
  end
end

-- Original source @LootingEvtLogic.lua, lines 1059-1065.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:OB_OnRep_InventoryRepData]
LootingEvtLogic.OB_OnRep_InventoryRepData = function()
  log("LootingEvtLogic.OB_OnRep_InventoryRepData")
  if not Facade.GameFlowManager:IsInOBMode() then
    return
  end
  LootingConfig.Events.evtOnInvMgrRepData:Invoke()
end

-- Original source @LootingEvtLogic.lua, lines 1067-1077.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:OB_OnRep_InventoryItemArray]
LootingEvtLogic.OB_OnRep_InventoryItemArray = function()
  if not Facade.GameFlowManager:IsInOBMode() then
    return
  end
  LootingConfig.Events.evtOnInvMgrRepData:Invoke()
end

-- Original source @LootingEvtLogic.lua, lines 1079-1161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:CheckAndUpdateOBLootState]
LootingEvtLogic.CheckAndUpdateOBLootState__L1079_1161 = function()
  local obInvMgr = Facade.GameFlowManager:GetOBInvMgr()
  if not isvalid(obInvMgr) then
    return
  end
  local bIsInSpectateMode = Facade.GameFlowManager:IsInSpectateMode()
  local obPlayerUin = Server.LootingServer:GetOBPlayerUin()
  local obLootObjUniqueID = Server.LootingServer:GetOBLootObjUnqiueID()
  local curOBLootObjUniqueID = isvalid(obInvMgr.LootingObj) and ULAI.GetObjectUniqueID(obInvMgr.LootingObj) or nil
  local bIsOpenBag = getField():IsLootPanelOrBag()
  if obPlayerUin ~= obInvMgr.PlayerUin then
    logerror("LootingEvtLogic.CheckAndUpdateOBLootState PlayerUin changed", ULuautils.GetUInt64String(obPlayerUin), ULuautils.GetUInt64String(obInvMgr.PlayerUin))
  end
  if bIsOpenBag ~= obInvMgr.bIsOpenBag then
    logerror("LootingEvtLogic.CheckAndUpdateOBLootState bIsOpenBag changed", bIsOpenBag, obInvMgr.bIsOpenBag)
  end
  if obLootObjUniqueID ~= curOBLootObjUniqueID then
    logerror("LootingEvtLogic.CheckAndUpdateOBLootState LootingObj changed", obInvMgr.LootingObj)
  end
  if obPlayerUin ~= obInvMgr.PlayerUin then
    Server.LootingServer:SetOBPlayerUin(obInvMgr.PlayerUin)
    getField().bHasFullUpdateOBData = false
    Module.Looting:StopAllLoots()
    Server.LootingServer:UpdateOBKeyChainData()
    if bIsInSpectateMode then
      if obInvMgr.bIsOpenBag then
        LootingLogic.OBOpenLootPanel()
      end
    else
      local pickupType = Server.LootingServer:GetCurrentOBPickupType()
      if pickupType then
        LootingLogic.OBOpenLootPanel()
      end
    end
  elseif bIsOpenBag ~= obInvMgr.bIsOpenBag then
    if obInvMgr.bIsOpenBag then
      if bIsInSpectateMode then
        LootingLogic.OBOpenLootPanel()
      end
    elseif bIsOpenBag and not getField().bOBIsActivelyOpenBag then
      Module.Looting:StopAllLoots()
    end
  elseif obLootObjUniqueID ~= curOBLootObjUniqueID then
    local gamePickupType = Server.LootingServer:GetCurrentOBPickupType()
    local lootObj = Server.LootingServer:GetCurrentOBLootObj()
    if gamePickupType ~= nil then
      Server.LootingServer:SetCurrentSelectorData({
        type = gamePickupType,
        interactors = {lootObj}
      })
      Server.LootingServer:FullUpdateOBLootingData()
    else
      Server.LootingServer:SetCurrentSelectorData()
    end
    if bIsOpenBag then
      if lootObj then
        getField():SetCurrentLootUIState(LootingConfig.ELootUIState.LootPanel)
      else
        getField():SetCurrentLootUIState(LootingConfig.ELootUIState.LootBag)
      end
      if IsHD() then
        local mainPanel = getField():GetMainPanel()
        if mainPanel then
          if gamePickupType then
            mainPanel:InitPanel(gamePickupType, {lootObj}, true)
          else
            mainPanel:InitPanel()
          end
        end
      else
        local mainPanel = getField():GetMainPanel()
        if mainPanel then
          mainPanel:SwitchFromLoot2BagView()
        end
      end
    elseif gamePickupType then
      LootingLogic.OBOpenLootPanel()
    end
  end
end

-- Original source @LootingEvtLogic.lua, lines 1163-1166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:OB_OnRep_PlayerUin]
LootingEvtLogic.OB_OnRep_PlayerUin = function()
  logerror("LootingEvtLogic.OB_OnRep_PlayerUin")
  LootingEvtLogic.CheckAndUpdateOBLootState()
end

-- Original source @LootingEvtLogic.lua, lines 1168-1171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:OB_OnRep_LootingObj]
LootingEvtLogic.OB_OnRep_LootingObj = function()
  logerror("LootingEvtLogic.OB_OnRep_LootingObj")
  LootingEvtLogic.CheckAndUpdateOBLootState()
end

-- Original source @LootingEvtLogic.lua, lines 1173-1176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:OB_OnRep_bIsOpenBag]
LootingEvtLogic.OB_OnRep_bIsOpenBag = function()
  logerror("LootingEvtLogic.OB_OnRep_bIsOpenBag")
  LootingEvtLogic.CheckAndUpdateOBLootState()
end

-- Original source @LootingEvtLogic.lua, lines 1178-1183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:OnRepInventoryRepData]
LootingEvtLogic.OnRepInventoryRepData = function()
  if Facade.GameFlowManager:IsInOBMode() then
    return
  end
  LootingConfig.Events.evtOnInvMgrRepData:Invoke()
end

-- Original source @LootingEvtLogic.lua, lines 1185-1198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:OnSpectateStatusChanged]
LootingEvtLogic.OnSpectateStatusChanged = function(bIsLiveSpectating)
  loginfo("LootingEvtLogic.OnSpectateStatusChanged", bIsLiveSpectating)
  if not bIsLiveSpectating then
    Module.Looting:StopAllLoots()
    Server.LootingServer:SetCurrentSelectorData()
    Server.LootingServer:SetOBPlayerUin(0)
    if ItemOperaTool.bInSettlement then
      Server.InventoryServer:ApplyCachedEquipProps()
    else
      Server.LootingServer:FetchPlayerItems()
    end
  end
end

-- Original source @LootingEvtLogic.lua, lines 1200-1204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:OnDeathDetailUIVisibilityChanged]
LootingEvtLogic.OnDeathDetailUIVisibilityChanged = function(bVisible)
  if bVisible then
    LootingLogic.CloseDetailPanel(true)
  end
end

-- Original source @LootingEvtLogic.lua, lines 1206-1213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnSpectateLootingStateChanged]
LootingEvtLogic.OnSpectateLootingStateChanged = function()
  local bAllowOutGameTeammatesOBInventory = Server.LootingServer:IsAllowOutGameTeammatesOBInventory()
  loginfo("LootingEvtLogic._OnSpectateLootingStateChanged", bAllowOutGameTeammatesOBInventory)
  local character = Facade.GameFlowManager:GetCharacter()
  if iscppvalid(character) then
    character:SetAllowOutGameTeammatesOBInventory(bAllowOutGameTeammatesOBInventory)
  end
end

-- Original source @LootingEvtLogic.lua, lines 1215-1219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnSystemSettingMainUIOpen]
LootingEvtLogic.OnSystemSettingMainUIOpen = function()
  if Facade.GameFlowManager:IsInSpectateMode() and InGameController:Get():IsStrictSOLMode() and Module.Looting:IsLootPanelOrBag() then
    Module.Looting:StopAllLoots()
  end
end

-- Original source @LootingEvtLogic.lua, lines 1221-1228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingEvtLogic][string:_OnSystemSettingMainUIClose]
LootingEvtLogic.OnSystemSettingMainUIClose = function()
  if Facade.GameFlowManager:IsInSpectateMode() and InGameController:Get():IsStrictSOLMode() and not Module.Looting:IsLootPanelOrBag() then
    local obInvMgr = Facade.GameFlowManager:GetOBInvMgr()
    if isvalid(obInvMgr) and obInvMgr.bIsOpenBag then
      LootingLogic.OBOpenLootPanel()
    end
  end
end

return LootingEvtLogic
